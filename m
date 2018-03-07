From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: setuid-wrapper: simplify readlink logic
Date: Wed, 07 Mar 2018 21:54:03 +0000
Message-ID: <35893.c371298449@nixpkgs.nixlore.dev>
In-Reply-To: <35893@nixpkgs.nixlore.dev>
References: <35893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35893#issuecomment-371298449
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess starting with `PATH_MAX*100` and multiplying by 10 is the way to go…
