From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby: bundle != bundler
Date: Fri, 03 Jul 2015 13:56:10 +0000
Message-ID: <8619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8619
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is not expected behaviour:

When I exec `bundle` I get install issues as a package in my rails application needs `ruby 2.2.0`, when I use `bundler` (mind the additional R), it works.

Seems like these two are not the same, but I guess they should be.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8619
