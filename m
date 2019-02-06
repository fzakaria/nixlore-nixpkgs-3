From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring test failure on staging
Date: Wed, 06 Feb 2019 22:04:13 +0000
Message-ID: <55293.c461206317@nixpkgs.nixlore.dev>
In-Reply-To: <55293@nixpkgs.nixlore.dev>
References: <55293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55293#issuecomment-461206317
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [fedora](https://src.fedoraproject.org/rpms/gnome-keyring/blob/master/f/gnome-keyring.spec) doesn't run the check phase, arch runs it but doesn't record the failure. So I'm guessing we should turn checking off.
