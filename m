From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libav install fails due to conflict ("out" vs "tools")
Date: Fri, 06 Mar 2015 11:57:04 +0000
Message-ID: <6682.c77548330@nixpkgs.nixlore.dev>
In-Reply-To: <6682@nixpkgs.nixlore.dev>
References: <6682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6682#issuecomment-77548330
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I fixed this now on master and 14.12. There was a misunderstanding of mine about interaction of multiple-outputs with nix-env installation by name (maybe it has changed,  I don't know). Anyway, now it installs both outputs, so there's even no point in having those symlinks (at least with installation by name).
