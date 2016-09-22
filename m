From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Thu, 22 Sep 2016 08:26:19 +0000
Message-ID: <18825.c248841362@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-248841362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also prefer `machinectl shell` over systemd-run
