From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] statsd: restore support for {influx,librato,stackdriver} backends
Date: Sun, 26 Nov 2017 12:00:01 +0000
Message-ID: <32051.c347003616@nixpkgs.nixlore.dev>
In-Reply-To: <32051@nixpkgs.nixlore.dev>
References: <32051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32051#issuecomment-347003616
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your test is not in `nixos/release.nix` it will be never executed by hydra.
