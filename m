From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Thu, 28 Mar 2019 03:50:55 +0000
Message-ID: <58464.c477437060@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#issuecomment-477437060
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens if you mean username/password: it's just nixos/nixos. It should be able to sudo without a password.

I got into a console and looked at the systemd journal. I can't copy-paste from the console so I apologize for the screenshot of text instead of copy-paste:
![no hosts template](https://user-images.githubusercontent.com/54573/55128742-0e5ca500-50eb-11e9-86f7-334c3cabc197.png)

It looks like cloud-init isn't very robust and doesn't like having "nixos" as the distro. I'll look into that more tomorrow.
