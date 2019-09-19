From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 16:22:42 +0000
Message-ID: <69088.c533206806@nixpkgs.nixlore.dev>
In-Reply-To: <69088@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#issuecomment-533206806
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing, before I forget: `nix-shell -I nixpkgs=$NIXPKGS -p webmacs --run "webmacs webmacs://version -i \"\""` opens a webmacs which claims to have

````
Qt version: 5.12.3
PyQt version: 5.13.0
````

This is disturbing.
