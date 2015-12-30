From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: current avidemux version fails to build
Date: Wed, 30 Dec 2015 02:22:37 +0000
Message-ID: <12028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12028
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avidemux changed its build process in version 2.6 so our 2.5.6 build worked, but we bumped the version to 2.6.9 which fails since 2015-10-28 13:31:04.
@jagajaga @viric should we roll back the version until a working PR for a 2.6.9 build comes along?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12028
