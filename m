From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab (and few others) use nix store to keep passwords
Date: Sat, 24 Sep 2016 03:22:51 +0000
Message-ID: <18881.c249342142@nixpkgs.nixlore.dev>
In-Reply-To: <18881@nixpkgs.nixlore.dev>
References: <18881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18881#issuecomment-249342142
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use paths to secrets at the moment, which works for containers too. Interestingly, there's no way to add files to the initramfs without putting it in store. Perhaps a topic for another issue, but a hook to copy stuff in to an initramfs when installing the bootloader seems like a good idea.
