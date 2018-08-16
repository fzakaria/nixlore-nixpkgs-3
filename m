From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: added groups kvm, render
Date: Thu, 16 Aug 2018 13:26:05 +0000
Message-ID: <45083.c413544540@nixpkgs.nixlore.dev>
In-Reply-To: <45083@nixpkgs.nixlore.dev>
References: <45083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45083#issuecomment-413544540
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set the NIX_PATH environment variable to your nixpkgs fork: `NIX_PATH=nixpkgs=/path/to/git/checkout`
then just checkout the 18.03 release branch and cherry-pick your changes.
