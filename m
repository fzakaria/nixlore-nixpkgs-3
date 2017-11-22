From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03pre120540.b8f7027360 breaks Xorg under VirtualBox
Date: Wed, 22 Nov 2017 01:09:19 +0000
Message-ID: <31889.c346211816@nixpkgs.nixlore.dev>
In-Reply-To: <31889@nixpkgs.nixlore.dev>
References: <31889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31889#issuecomment-346211816
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after the update I see the newest driver is for server 1.18.  Apparently something is interfering with the option attempting to switch your system to 1.18 instead of the default 1.19, though it's suspicious it started just when vbox is updated.
