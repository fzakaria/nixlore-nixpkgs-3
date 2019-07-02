From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_5_0 not working even through it appears with nix search
Date: Tue, 02 Jul 2019 07:31:11 +0000
Message-ID: <63951.c507556682@nixpkgs.nixlore.dev>
In-Reply-To: <63951@nixpkgs.nixlore.dev>
References: <63951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63951#issuecomment-507556682
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I don't know why I thought you were getting the list on the web.  Still, I think the problem is that first you searched, then the `--upgrade` step forwarded the channel to version where 5.0 is not anymore.
