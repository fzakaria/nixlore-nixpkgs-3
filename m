From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.24 -> 1.8.25
Date: Wed, 19 Sep 2018 06:55:38 +0000
Message-ID: <46057.c422678665@nixpkgs.nixlore.dev>
In-Reply-To: <46057@nixpkgs.nixlore.dev>
References: <46057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46057#issuecomment-422678665
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No mass rebuild.

- reverted on staging in 5a9c9162228bc0e3d13b316ecf1578bee2cd32e1
- applied to master in b026786e77ac4752aee44da47f0597917049dee6 so we can do the next bump.
