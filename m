From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 16:09:07 +0000
Message-ID: <83896.c607342625@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#issuecomment-607342625
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Currently in my mind I wonder if php.packages and php.extensions (or php.pkgs and php.exts) is less confusing, but of course that would potentially end up making buildEnv more verbose.
> 
> I think we should typically go for the verbose options. Readability is important. Now, we already use `pkgs` everywhere, so maybe not change that one, but `exts` is...strange.

Yeah, but since there's a lot of extensions from upstream and a smaller set of extensions from 3rd party sources. We kinda wanted to make a distinction between the two types since that can indicate how reliable and maintained they are.
