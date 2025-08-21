# G-Talk MP3 ファイル リネームスクリプト

この PowerShell スクリプトは、指定されたフォルダ内のすべての`.mp3`ファイルを、G-Talk ペンデバイスで再生可能な連番のファイル名（例: `DS000.mp3`）にリネームします。

## 使い方

管理者として起動した Windows PowerShell からスクリプトを実行し、引数としてドライブとフォルダ名を指定します。

```powershell
.\rename-gtalk-mp3.ps1 -drive <ドライブ> -folder <フォルダ名>
```

- <ドライブ>: 対象フォルダが存在するドライブ（例: `F`）。

- <フォルダ名>: `.mp3`ファイルが含まれるフォルダの名前（例: `D231300541704`）。

## 実行例

以下のコマンドは、`F:\private\GMVRC\D231300541704` ディレクトリ内のすべての`.mp3`ファイルをリネームします。

```powershell
.\rename-gtalk-mp3.ps1 -drive F -folder D231300541704
```

## 注意事項

指定されたドライブやフォルダが存在しない場合、スクリプトはエラーメッセージを表示して終了します。

ファイルは`Get-ChildItem`で取得された順序でリネームされます。

新しいファイル名は、`DS000.mp3`, `DS001.mp3`, `DS002.mp3`... の形式になります。

# G-Talk MP3 Renamer Script

This PowerShell script renames all `.mp3` files in a specified folder to a sequential format required for G-Talk pen devices, starting with "DS" and followed by a three-digit number.

## Usage

Run a script with administrative privileges using PowerShell, providing the drive and folder name as arguments.

```powershell
.\rename-gtalk-mp3.ps1 -drive <drive> -folder <folder name>
```

- `<drive>`: The drive where the target folder is located (e.g., `F`).
- `<folder name>`: The name of the folder containing the .mp3 files (e.g., `D231300541704`).

## Example

The following command renames all `.mp3` files in the `F:\private\GMVRC\D231300541704` directory.

```powershell
.\rename-gtalk-mp3.ps1 -drive F -folder D231300541704
```

## Notes

If the specified drive or folder does not exist, the script will display an error message and exit.

The files will be renamed in the order they are returned by `Get-ChildItem`.

The new file names will be in the format `DS000.mp3`, `DS001.mp3`, `DS002.mp3`, and so on.
