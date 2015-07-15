From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml modules needed for XAPI (XenServer)
Date: Wed, 15 Jul 2015 17:36:42 +0000
Message-ID: <8672.c121688479@nixpkgs.nixlore.dev>
In-Reply-To: <8672@nixpkgs.nixlore.dev>
References: <8672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8672#issuecomment-121688479
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Concerning the change from fetchurl to fetchFromGithub, is there a
> tool to do the conversion automatically

I’ve got no idea. I’d just do it lazily, when a package breaks or is
updated. Or when adding a new package.

> Also, would you be fine with the changes in #8705 ?

Not at all. It looks like a random and massive breaking of the nixpkgs API.
