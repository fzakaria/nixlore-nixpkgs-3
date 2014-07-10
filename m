From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] httpd: disable logging when logFormat = "none"
Date: Thu, 10 Jul 2014 12:39:11 +0000
Message-ID: <3230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3230
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this patch prevents duplicate logging when logPerVirtualHost = false but using customized logging in services.httpd.extraConfig .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3230
base-commit: f5756aa3bb3130053c943129097755d0c1219634
