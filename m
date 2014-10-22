From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Do not merge] Rust packaging
Date: Wed, 22 Oct 2014 11:24:12 +0000
Message-ID: <4568.c60070213@nixpkgs.nixlore.dev>
In-Reply-To: <4568@nixpkgs.nixlore.dev>
References: <4568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4568#issuecomment-60070213
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Not at all. The problem with building cargo itself is that one of its native dependencies does not built because of a missing flag somewhere. If you want to investigate the problem, you can try to build cargo outside of nixpkgs, the same problem will appears.
