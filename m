From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: add wrapper testing for libGL
Date: Sat, 30 Dec 2017 22:52:40 +0000
Message-ID: <33213.c354573088@nixpkgs.nixlore.dev>
In-Reply-To: <33213@nixpkgs.nixlore.dev>
References: <33213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213#issuecomment-354573088
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably, this is a bug in `nixos/modules/security/wrappers/wrapper.c`. But I don't understand why Steam has any business with setuid wrapper.
