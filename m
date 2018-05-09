From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: 3.10.2 -> 3.10.3
Date: Wed, 09 May 2018 07:00:15 +0000
Message-ID: <39795.c387640346@nixpkgs.nixlore.dev>
In-Reply-To: <39795@nixpkgs.nixlore.dev>
References: <39795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39795#issuecomment-387640346
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like this is causing a segmentation fault on staging:

https://hydra.nixos.org/build/73867451/nixlog/2

I honestly have no idea what's going on since it is working fine on master.
