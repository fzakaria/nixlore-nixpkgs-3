From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use jre_headless where applicable
Date: Wed, 08 Feb 2017 18:45:53 +0000
Message-ID: <22566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22566
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Now that we have minimal `jre_headless` and `jre` has an increased closure size because of GTK it'd be nice to use the former where applicable. Applications like compilers, build managers should benefit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22566
