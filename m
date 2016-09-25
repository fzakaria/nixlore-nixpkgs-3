From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: darwin bootstrap fixes
Date: Sun, 25 Sep 2016 16:36:38 +0000
Message-ID: <18930.c249431662@nixpkgs.nixlore.dev>
In-Reply-To: <18930@nixpkgs.nixlore.dev>
References: <18930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18930#issuecomment-249431662
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley using a package as a build input is supposed to Just Work, if not that's a bug in its own right. It's generally unnecesary to specify `dev` to get headers and pkg-config files.
