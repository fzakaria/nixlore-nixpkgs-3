From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 20:03:49 +0000
Message-ID: <45727.c417086808@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417086808
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do agree that `allowUnsupportedSystem` influencing optional dependencies is a bit awkward because meta broken/supported isn't clearly separated in nixpkgs.

@Ericson2314 libseccomp isn't required on linux, I have an arm box where I disabled that because because it didn't work. `filter-syscalls` does have to be disabled in nix.conf if it's not available IIRC.
