From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: fix patch hash
Date: Fri, 19 Jan 2018 15:05:04 +0000
Message-ID: <30992.c358990951@nixpkgs.nixlore.dev>
In-Reply-To: <30992@nixpkgs.nixlore.dev>
References: <30992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30992#issuecomment-358990951
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej @wizeman this actually seems to have produced a broken hash. See #34046 for my confusion on the issue. I'll probably revert it, since any attempt to `--check` that `fetchpatch` call now fails.
