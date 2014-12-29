From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: 2.6.2 -> 2.6.4
Date: Mon, 29 Dec 2014 16:36:17 +0000
Message-ID: <5501.c68272832@nixpkgs.nixlore.dev>
In-Reply-To: <5501@nixpkgs.nixlore.dev>
References: <5501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5501#issuecomment-68272832
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0ral sorry on phone but on the wiki are instructions and there was also a
PR by @nbp for a script that helps.

Basically, you should be on the commit that was built by hydra so you don't
rebuild what you didn't change. It's the last part of the channel download
name.
