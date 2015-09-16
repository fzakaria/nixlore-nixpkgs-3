From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 UEFI install fails to boot with Nvidia (nouveau)
Date: Wed, 16 Sep 2015 22:52:37 +0000
Message-ID: <9893.c140918688@nixpkgs.nixlore.dev>
In-Reply-To: <9893@nixpkgs.nixlore.dev>
References: <9893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-140918688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, but I don't see how else would X find the nouveau module; perhaps we should provide it to better handle X on nvidia without specifying `videoDrivers`.

That is likely completely separate thing from console breaking due to KMS (which is what the report looks like).
