From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Wed, 14 Jun 2017 09:41:30 +0000
Message-ID: <26546.c308380024@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308380024
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm 
i think we should allow `unknown` in principle but in an extra commit add it to `lib/licenses.nix` and 
```
  unknown = {
    fullName = "unknown";
    free = false;
  };
```
what do you think?

@vaartis you can simply put all the perlPackages into one PR. that said, i would even squash this whole PR into one commit.
