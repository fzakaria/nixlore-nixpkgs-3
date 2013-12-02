From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R should not depend on TexLive by default
Date: Mon, 02 Dec 2013 20:33:47 +0000
Message-ID: <1311.c29654739@nixpkgs.nixlore.dev>
In-Reply-To: <1311@nixpkgs.nixlore.dev>
References: <1311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1311#issuecomment-29654739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even now, texLive is just a build-time dependency, right? I don't see that as a problem -- e.g. when using substitutes you won't need to have any texLive.
