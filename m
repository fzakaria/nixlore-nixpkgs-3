From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: fix module and corresponding test
Date: Sat, 21 Jul 2018 12:50:35 +0000
Message-ID: <43844.c406794734@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844#issuecomment-406794734
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@binarin that's not systemd , but a hard-coded timeout in `nixos-test-driver`:

https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/Machine.pm#L231
