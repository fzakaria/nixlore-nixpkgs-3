From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious failed mount units block other services from starting
Date: Mon, 28 Apr 2014 15:17:51 +0000
Message-ID: <2362.c41570895@nixpkgs.nixlore.dev>
In-Reply-To: <2362@nixpkgs.nixlore.dev>
References: <2362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2362#issuecomment-41570895
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supposedly you can set the `nofail` mount option. But I don't think this should be the default, it's safer to assume that file systems _are_ critical.
