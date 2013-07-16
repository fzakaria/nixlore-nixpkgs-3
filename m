From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm updates
Date: Tue, 16 Jul 2013 09:51:40 +0000
Message-ID: <574.c21031798@nixpkgs.nixlore.dev>
In-Reply-To: <574@nixpkgs.nixlore.dev>
References: <574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574#issuecomment-21031798
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik, the infinite restart cycle is caused by https://bugs.launchpad.net/lightdm-gtk-greeter/+bug/1161883. I have done some work upgrading to an even newer lightdm than what is in this pull request, but it doesn't solve that problem. Breaking the icons is a very visible user change (and regression), and seeing as a newer lightdm doesn't seem to really fix any problems we currently have, it might be worth waiting until the lightdm-gtk-greeter bug above is fixed.
