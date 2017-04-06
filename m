From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename the httpd module to apache
Date: Thu, 06 Apr 2017 08:59:24 +0000
Message-ID: <24670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24670
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`httpd` is a generic name for an http daemon, and is [not specific to the apache HTTP server](https://en.wikipedia.org/wiki/Httpd).  
To avoid confusion and put apache to an equal level with other http daemons available in NixOS, the `services.httpd` module namespace should be renamed to `services.apache`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24670
