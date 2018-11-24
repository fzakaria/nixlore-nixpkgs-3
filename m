From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a "high security" profile
Date: Sat, 24 Nov 2018 13:10:37 +0000
Message-ID: <20161.c441366909@nixpkgs.nixlore.dev>
In-Reply-To: <20161@nixpkgs.nixlore.dev>
References: <20161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20161#issuecomment-441366909
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possibility that occurrred to me is setting an internal flag in the hardened profile that other modules can condition on to select "paranoid" defaults (sacrificing features and/or performance).

Other than that I think it makes sense to continue this issue via concrete PRs against the hardened profile.
