From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Sat, 24 Feb 2018 13:00:01 +0000
Message-ID: <35464.c368226972@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-368226972
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually I recognized that if I stop the gpg-agent socket manually (`systemctl --user stop  gpg-agent.socket`) the gpg-agent starts itself up again using the correct pinentry. Yet, after a reboot or even login it breaks again but can be resolved the same way..
