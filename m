From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement a simple way to hook into local credential stores
Date: Thu, 02 Oct 2014 08:11:08 +0000
Message-ID: <4367.c57596447@nixpkgs.nixlore.dev>
In-Reply-To: <4367@nixpkgs.nixlore.dev>
References: <4367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4367#issuecomment-57596447
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `systemd-ask-password` in my configuration.nix in a systemd service which pipes the answer to the program that needs it. Then I use `systemd-tty-ask-password-agent` on a tty to supply the password to the service.
