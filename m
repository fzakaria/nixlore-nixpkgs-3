From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Tue, 12 Jul 2016 11:56:51 +0000
Message-ID: <16641.c232024723@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-232024723
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that upstream is [reporting](https://www.virtualbox.org/ticket/15589#comment:1) that I probably don't have the modesetting X.Org driver installed which should be required. 

I see that @edolstra removed the `modesetting` driver in https://github.com/NixOS/nixpkgs/commit/18e067ac808d5559aac21468c877e704fda1ae50 with the explanation that it's part of xorg-server now.

I'm running X.Org X Server 1.17.4. I'm going to find out if the modesetting driver really is part of 1.17.4.
