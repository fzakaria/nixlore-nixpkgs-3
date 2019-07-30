From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix store on nilfs2 does not work out of the box
Date: Tue, 30 Jul 2019 10:02:27 +0000
Message-ID: <65548.c516353882@nixpkgs.nixlore.dev>
In-Reply-To: <65548@nixpkgs.nixlore.dev>
References: <65548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65548#issuecomment-516353882
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related, the `nilfs_cleanerd` garbage collection daemon appears to not get started when the filesystem is mounted from the `initrd`. Probably because the mount helper is bypassed?
