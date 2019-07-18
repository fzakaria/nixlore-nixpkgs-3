From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: iris is not being built
Date: Thu, 18 Jul 2019 08:25:57 +0000
Message-ID: <65016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65016
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `iris` gallium driver is not being built with mesa 19.1, unfortunately, as it is not currently included when building `auto` `gallium_drivers`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65016
