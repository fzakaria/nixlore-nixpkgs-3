From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd module: add option to specify generators
Date: Sat, 26 Sep 2015 16:38:44 +0000
Message-ID: <10076.c143468901@nixpkgs.nixlore.dev>
In-Reply-To: <10076@nixpkgs.nixlore.dev>
References: <10076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10076#issuecomment-143468901
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any comments or objections?

Besides the new `systemd.generators` option, the PR contains some re-structuring of `environment.etc` options that were necessary for implementing the `systemd.generators` option. The re-structuring does not introduce any functional change.
