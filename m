From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Tue, 13 Feb 2018 09:02:06 +0000
Message-ID: <22357.c365193824@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-365193824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin: do you remember how the **ruby** (<2.4?) breakage manifests?  All the versions seem to build and respond to `--help` and `--version`, and I can't see any comment fixing it (except for switch to 2.4 by default).  Hidden breakages tend to be unpleasant.
