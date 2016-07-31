From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Sun, 31 Jul 2016 09:16:45 +0000
Message-ID: <15361.c236419747@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-236419747
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem description makes no sense. Without more information I don't know how anybody can help you.

If `chown`ing a directory that already has the correct ownership somehow fixes the problem for you, I suggest you add it to the transmission `preStart` script in your configuration.nix.
