From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.cherrypy: deprecating python 2.7
Date: Mon, 25 Nov 2019 07:58:50 +0000
Message-ID: <73927.c558036479@nixpkgs.nixlore.dev>
In-Reply-To: <73927@nixpkgs.nixlore.dev>
References: <73927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73927#issuecomment-558036479
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes

On Mon, Nov 25, 2019, 01:45 Florian Klink <notifications@github.com> wrote:

> @FRidh <https://github.com/FRidh> I checked nixpkgs for usage of cherrypy
> with python2:
>
> pkgs/applications/networking/flexget/default.nix # uses python3
> pkgs/applications/networking/p2p/tribler/default.nix # uses python2
> pkgs/applications/version-management/bugseverywhere/default.nix # uses python2, but: "Upstream stopped development of this package. If this package does not build anymore, feel free to remove it"
> pkgs/development/python-modules/WSME/default.nix # no specific versioning
> pkgs/development/python-modules/cheroot/default.nix # no specific versioning
> pkgs/development/python-modules/cherrypy/default.nix # python3 version (to be kept)
> pkgs/development/python-modules/cherrypy/17.nix # python2 version (to be removed)
> pkgs/development/python-modules/ws4py/default.nix # no specific versioning
> pkgs/development/python-modules/zerobin/default.nix # no specific versioning
> pkgs/games/mnemosyne/default.nix # no specific versioning
> pkgs/servers/sickbeard/default.nix # python2 only, but from 2016
> pkgs/tools/admin/salt/pepper/default.nix # no specific versioning
> pkgs/tools/filesystems/ceph/default.nix # python3
>
> I think we should check what of these packages can be moved to python3 by
> now, but it doesn't look like a too complex thing to solve.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/73927?email_source=notifications&email_token=AAQHZ32IZGEPKMAWDS7SLBTQVMN3PA5CNFSM4JQTMNF2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEFAZYFY#issuecomment-557947927>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ34ZLNXMBXHSXHY4KW3QVMN3PANCNFSM4JQTMNFQ>
> .
>
