From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable IPv6 support on CloudFront / cache.nixos.org
Date: Fri, 09 Dec 2016 15:24:03 +0000
Message-ID: <21020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21020
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

CloudFront now supports ipv6 in multiple edge locations, and appears to be in all edges we use: https://ipv6deployedtoyouredgelocation.com/index.html

Users should be able to fetch substitutions using IPv6 to access our cache.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21020
