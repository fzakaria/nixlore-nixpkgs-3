From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3.14 requires new fontconfig
Date: Tue, 23 Sep 2014 14:20:42 +0000
Message-ID: <4232.c56526756@nixpkgs.nixlore.dev>
In-Reply-To: <4232@nixpkgs.nixlore.dev>
References: <4232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4232#issuecomment-56526756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: /etc is set by nixos, but people will certainly keep some packages linked against older fontconfig versions, at least for some time. These will stop working at all (crash, IIRC). Similarly on non-nixos, you can very easily have incompatible /etc, as it is completely out of control.
