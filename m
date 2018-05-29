From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.pam.usb seems to be broken on unstable
Date: Tue, 29 May 2018 23:19:19 +0000
Message-ID: <33699.c392978683@nixpkgs.nixlore.dev>
In-Reply-To: <33699@nixpkgs.nixlore.dev>
References: <33699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33699#issuecomment-392978683
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft [pam_usb](https://github.com/aluzzardi/pam_usb) seems to be unmaintained. The GitHub and SourceForge pages seem to have no activity since 2015.

It may be worth considering to deprecate and then remove the module.


Cc
@fpletz @grahamc of the NixOS security group (since this may be a security issue too)
