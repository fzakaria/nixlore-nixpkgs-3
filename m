From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: openclipart integration is broken
Date: Thu, 27 Dec 2018 13:29:26 +0000
Message-ID: <52963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52963
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Inkscape has support for openclipart but it doesn't work in the package provided by nixpkgs.

### Steps to reproduce
1. Start inkscape
2. Go to File -> Import Clip Art...
3. Enter a search term and click the Search button.
4. See the ```Could not connect to the Open Clip Art``` in the GUI and
```
** (inkscape:19026): WARNING **: 14:25:09.396: ImportDialog::on_xml_file_read():
	Failed to retrieve 'http://openclipart.org/media/feed/rss/car'
	TLS support is not available
```
in the terminal.

## Technical details

NixOS 18.09 and nixpkgs master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52963
