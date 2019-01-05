From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch produces warnings about systemd-udev-settle service
Date: Sat, 05 Jan 2019 12:52:36 +0000
Message-ID: <21954.c451653087@nixpkgs.nixlore.dev>
In-Reply-To: <21954@nixpkgs.nixlore.dev>
References: <21954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21954#issuecomment-451653087
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrissound I forgot to make it a list. The empty string makes systemd first resets the option so it can be overriden afterwards.
