From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Thu, 16 Apr 2020 13:29:51 +0000
Message-ID: <85317.c614653621@nixpkgs.nixlore.dev>
In-Reply-To: <85317@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#issuecomment-614653621
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jörg Thalheim <notifications@github.com> writes:

> The tmpfiles rules line above needs to be changed to
> `/var/lib/rss2mail` because new users won't have this directory yet.

Won't systemd create it from StateDirectory?
