From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okular cannot open PDF files outside of KDE
Date: Sat, 02 Apr 2016 10:44:13 +0000
Message-ID: <14390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14390
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my unstable NixOS system, `okular` (KDE document viewer) is not able to open PDF files when run outside of the KDE desktop.

When trying to do so it shows a notification saying the file cannot be opened, and gives the following messages in the terminal:

```
okular(13454)/okular (app) Okular::Document::openDocument: No plugin for mimetype '"application/pdf"'.
```

I has been installed by adding `kde5.okular` to `environment.systemPackages`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14390
