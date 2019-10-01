From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kwallet doesn't unlock on login
Date: Tue, 01 Oct 2019 21:22:58 +0000
Message-ID: <69632.c537236420@nixpkgs.nixlore.dev>
In-Reply-To: <69632@nixpkgs.nixlore.dev>
References: <69632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69632#issuecomment-537236420
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to make sure /run/current-system/sw/etc/xdg/autostart/pam_kwallet_init.desktop is being run on startup.
