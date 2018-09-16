From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: make overriding the install path easier
Date: Sun, 16 Sep 2018 22:19:23 +0000
Message-ID: <46742.c421843364@nixpkgs.nixlore.dev>
In-Reply-To: <46742@nixpkgs.nixlore.dev>
References: <46742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46742#issuecomment-421843364
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> exporting $prefix from the shell is useless since nixpkgs overrides it somewhere it seems.

Do you export before running the configure phase?

Your workflow looks difficult, have you tried [nix-debug-shell](https://github.com/dezgeg/nix-debug-shell)?
