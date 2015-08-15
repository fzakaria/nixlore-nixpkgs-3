From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools spams the logs
Date: Sat, 15 Aug 2015 21:49:37 +0000
Message-ID: <9262.c131452609@nixpkgs.nixlore.dev>
In-Reply-To: <9262@nixpkgs.nixlore.dev>
References: <9262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9262#issuecomment-131452609
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe let's create a patch and try to make a PR to https://github.com/vmware/open-vm-tools?
For example checking if we have `nixos-config` in `$NIX_PATH`? Or what's a best way to determ that this OS is NixOS?
