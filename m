From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dnscrypt-proxy service
Date: Tue, 11 Nov 2014 22:15:18 +0000
Message-ID: <4950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4950
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For background, see https://www.opendns.com/about/innovations/dnscrypt/.

I've been using this for a while now, and it works for my use case.
Please review carefully, though, as this is the first service module I've created.
The module interface currently only exposes options I care about.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4950
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
