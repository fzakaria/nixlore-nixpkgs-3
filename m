From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php: add optional ZTS support and new PECL module pthreads
Date: Tue, 06 Jan 2015 12:10:50 +0000
Message-ID: <5601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5601
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zend Thread Safety cannot be enabled post build; it is a build time configuration option.
pthreads requires a build of PHP with ZTS (Zend Thread Safety) enabled

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5601
base-commit: f48cd56cbe7830082e1640a32a5c6e963f4db434
