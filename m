From: "diegs" <diegs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Thu, 20 Apr 2017 08:00:07 +0000
Message-ID: <24172.c295619952@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-295619952
X-GitHub-Login: diegs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `systemd.targets."multi-user".conflicts = [ "getty@tty1.service" ]` worked on my laptop with an Intel GPU. Thank you for that fix!
