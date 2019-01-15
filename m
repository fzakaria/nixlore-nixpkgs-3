From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki: impossible to install add-ons
Date: Tue, 15 Jan 2019 22:17:01 +0000
Message-ID: <54009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54009
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to install an add-on, one gets a traceback ending with `SSL_CERTIFICATE_VERIFY_FAILED`.

This seems to happen for other OSes too, cf. https://ankiweb.net/shared/info/1710898344 . A solution appears to be available on this page by grepping for `Finally got it working on Mac OS High Sierra.`.

This solution appears to be using `python3` and setting the correct certificates for it.

### Steps to reproduce

Try to install add-on 969733775 (for instance)

cc @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54009
