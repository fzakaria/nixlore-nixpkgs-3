From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meltdown and Spectre patches for NixOS
Date: Thu, 04 Jan 2018 02:55:57 +0000
Message-ID: <33414.c355186944@nixpkgs.nixlore.dev>
In-Reply-To: <33414@nixpkgs.nixlore.dev>
References: <33414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33414#issuecomment-355186944
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release-17.09 and unstable branches both have the updating the Latest kernel (4.14.11) 1e129a3f9934ae62b77475909f6812f2ac3ab51f / dd396efe68b66be8e0b252a875c64f98f4e312cb which I _believe_ does, include the KPTI / KAISER patches.

The nixos-17.09 channel has been updated to include the patch, but Unstable has not yet updated.

As far as I know, upstream 4.9 and 4.4 do not include these patches yet, and NixOS hasn't applied the patches either. If you'd like to help please do :)
