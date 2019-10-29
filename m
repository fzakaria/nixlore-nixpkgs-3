From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFE(nixos): Add generic target for internet accessibility
Date: Tue, 29 Oct 2019 14:14:47 +0000
Message-ID: <70960.c547440928@nixpkgs.nixlore.dev>
In-Reply-To: <70960@nixpkgs.nixlore.dev>
References: <70960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70960#issuecomment-547440928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well then this is not an issue with Systemd but with your specific network manager. Different networking managers will require different workarounds to make such a systemd target. I once had implemented a script that really monitors my network but for [connman](https://01.org/connman). 

My opinion in this matter, is that this is not a NixOS specific issue, but a general Linux "we never agree on anything" type of issue. NetworkManager sure has an API you should be able to abuse and craft a script that will suit your needs.
