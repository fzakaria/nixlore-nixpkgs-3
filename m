From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo-vm: Disable "pic" hardening
Date: Tue, 04 Apr 2017 04:21:50 +0000
Message-ID: <24595.c291389530@nixpkgs.nixlore.dev>
In-Reply-To: <24595@nixpkgs.nixlore.dev>
References: <24595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24595#issuecomment-291389530
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be only a partial fix. On the one hand it permits me to run `pharo-launcher` but on the other hand there is a different error when trying to run the latest Pharo image by downloading it and running `pharo-spur-vm-x Pharo-50771.image`.

nixpkgs is bundling two Pharo VMs and it could be that the traditional one is working while the new Spur VM is still broken. I'll dig a little more.
