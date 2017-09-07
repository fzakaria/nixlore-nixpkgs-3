From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guake broken
Date: Thu, 07 Sep 2017 10:38:35 +0000
Message-ID: <19576.c327762432@nixpkgs.nixlore.dev>
In-Reply-To: <19576@nixpkgs.nixlore.dev>
References: <19576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19576#issuecomment-327762432
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine Hi, I have recently installed fresh nixos and guake installed almost correctly.
It had stilled complained about missing schema, but the build file explicitly mentions this:

> After starting Guake it will give the error message "Guake can not init! Gconf Error. Have you installed  guake.schemas properly?",
> which will have to be resolved manually, because I have not found a way to automate this, without  being impure.

So I believe this ticket can be closed, except maybe, we can take the risks and actually install the schemas by default (not sure what impact does this have). I wonder how nixos manages (should manage?) the gnome schemas and other impure assets.
