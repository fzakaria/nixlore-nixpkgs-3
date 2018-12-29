From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-bind-exporter: add module
Date: Sat, 29 Dec 2018 03:50:21 +0000
Message-ID: <52726.c450462973@nixpkgs.nixlore.dev>
In-Reply-To: <52726@nixpkgs.nixlore.dev>
References: <52726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52726#issuecomment-450462973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah just hardcode the pid file in that case. I doubt anybody would ever want to change the location of it.
