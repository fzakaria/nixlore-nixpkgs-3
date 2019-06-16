From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could an interrupted nixos-rebuild fail to release locks, preventing future rebuilds?
Date: Sun, 16 Jun 2019 15:59:53 +0000
Message-ID: <63183.c502464375@nixpkgs.nixlore.dev>
In-Reply-To: <63183@nixpkgs.nixlore.dev>
References: <63183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63183#issuecomment-502464375
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the proper (safe) way to restart the daemon? Just `systemctl restart`?
