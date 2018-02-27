From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine: build times?
Date: Tue, 27 Feb 2018 00:16:03 +0000
Message-ID: <35688.c368698817@nixpkgs.nixlore.dev>
In-Reply-To: <35688@nixpkgs.nixlore.dev>
References: <35688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35688#issuecomment-368698817
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see any non-finishes on Hydra.  The one you pointed to has succeeded, but the _request_ for the build has been aborted in the meantime (Hydra won't cancel running steps due to this).
