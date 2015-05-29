From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba and it's dependencies
Date: Fri, 29 May 2015 21:30:18 +0000
Message-ID: <8067.c106940782@nixpkgs.nixlore.dev>
In-Reply-To: <8067@nixpkgs.nixlore.dev>
References: <8067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8067#issuecomment-106940782
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we could make something like libsamba and smbclient which give just the
libraries and smbclient binary without any of those dependencies.

On Fri, May 29, 2015, 13:48 Arseniy Seroka notifications@github.com wrote:

> Why do we have ceph, openldap, cups etc. enabled by default in samba4?
> 
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L8975
> That makes a big overhead on desktop systems, where ceph and openldap are
> not needed in general.
> I think it's better to disable them from current samba4 pkg. And make
> smth like samba_full instead of samba_light.
> cc @wkennington https://github.com/wkennington @rickynils
> https://github.com/rickynils @vcunat https://github.com/vcunat
> @edolstra https://github.com/edolstra @oxij https://github.com/oxij
> @edwtjo https://github.com/edwtjo
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8067.
