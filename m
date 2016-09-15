From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fetchdir
Date: Thu, 15 Sep 2016 00:34:31 +0000
Message-ID: <18613.c247199148@nixpkgs.nixlore.dev>
In-Reply-To: <18613@nixpkgs.nixlore.dev>
References: <18613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18613#issuecomment-247199148
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc For reference this is directly used by [a package](https://github.com/NixOS/nixpkgs/pull/18614), in an epic yak-shaving adventure.

It should of course only be used if one can be sure the upstream folder doesn’t change until the next version is released.
