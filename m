From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 packages missing from binary cache
Date: Mon, 21 Nov 2016 17:13:59 +0000
Message-ID: <20445.c262003185@nixpkgs.nixlore.dev>
In-Reply-To: <20445@nixpkgs.nixlore.dev>
References: <20445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20445#issuecomment-262003185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kde5.gwenview.meta.platforms` is missing; this should be (also) fixed by #19990 in future. EDIT: `kdeWrapper` is eating `meta`, apparently.
