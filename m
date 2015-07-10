From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtox on master missing 99% of in-application icons
Date: Fri, 10 Jul 2015 18:32:19 +0000
Message-ID: <8648.c120488688@nixpkgs.nixlore.dev>
In-Reply-To: <8648@nixpkgs.nixlore.dev>
References: <8648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8648#issuecomment-120488688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That could be some qt5 change. So far I've only solved some gtk in-app icons by wrap-extending `$XDG_DATA_DIRS` by `$XDG_ICON_DIRS` (defined by some icon-providing packages that need to be in build inputs for this to work).
