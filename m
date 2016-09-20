From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Inappropriate ioctl for device while reading flags on /var/empty" when /var/empty is on tmpfs
Date: Tue, 20 Sep 2016 12:28:34 +0000
Message-ID: <18781.c248286744@nixpkgs.nixlore.dev>
In-Reply-To: <18781@nixpkgs.nixlore.dev>
References: <18781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18781#issuecomment-248286744
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the end, having `/var/empty` as a symlink to nix store wasn't such a bad idea.

Should we just skip immutability guarantee if tmpfs is used?
