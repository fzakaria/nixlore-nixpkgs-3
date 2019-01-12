From: "rain-1" <rain-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mupdf .desktop file mimetype assocations
Date: Sat, 12 Jan 2019 22:15:39 +0000
Message-ID: <53856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53856
X-GitHub-Login: rain-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mupdf `.desktop` file does not provide any mimetype assocations, even though mupdf can open PDF, XPS, OpenXPS, CBZ, EPUB, and FictionBook 2.

https://github.com/NixOS/nixpkgs/blob/a1aee1bd832cb708ccafefc38274b3aba7291919/pkgs/applications/misc/mupdf/default.nix

Please add the following line to the `.desktop` file (line 84):

```
MimeType=application/pdf;application/x-pdf;application/x-cbz;application/oxps;application/vnd.ms-xpsdocument;application/epub+zip
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53856
