From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Load ehci_hcd before ohci_hcd and uhci_hcd
Date: Mon, 07 Jul 2014 10:18:31 +0000
Message-ID: <3180.c48161945@nixpkgs.nixlore.dev>
In-Reply-To: <3180@nixpkgs.nixlore.dev>
References: <3180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3180#issuecomment-48161945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the whole Debian file could be pulled, so it would be easier to update these hacks. We do this already to pull driver blacklists from Ubuntu since #1618. It surprises me that they haven't pulled these changes from Debian (yet? not even for Utopic), but I don't really understand which things from Debian they adopt.
