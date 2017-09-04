From: "d3xter" <d3xter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: httpd.documentRoot: Create folder if missing
Date: Mon, 04 Sep 2017 10:22:16 +0000
Message-ID: <28966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28966
X-GitHub-Login: d3xter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Folder specified as services.httpd.documentRoot is not created automatically.
Apache2 fails to start afterwards, because its documentRoot is non-existing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28966
