From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libinput: Add package and xf86inputlibinput.package options
Date: Wed, 22 Apr 2020 14:55:04 +0000
Message-ID: <85779.c617829748@nixpkgs.nixlore.dev>
In-Reply-To: <85779@nixpkgs.nixlore.dev>
References: <85779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85779#issuecomment-617829748
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think overriding libinput is something we should promote. Modifying NixOS modules locally for people affected is trivial and we should rather strive the fix the actual bug.
