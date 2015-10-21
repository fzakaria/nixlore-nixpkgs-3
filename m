From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Wed, 21 Oct 2015 07:57:41 +0000
Message-ID: <10421.c149809125@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-149809125
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapGApps` handles mainly glib stuff (and some gstreamer); I think it's suitable to use it there.
