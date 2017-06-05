From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: Fix python import error
Date: Mon, 05 Jun 2017 13:09:25 +0000
Message-ID: <26375.c306183232@nixpkgs.nixlore.dev>
In-Reply-To: <26375@nixpkgs.nixlore.dev>
References: <26375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26375#issuecomment-306183232
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I just tried, but it doesn't work when I use `--set` . When I use `--prefix` , I get a really long `PYTHONPATH` . But when I use `--set` , I only get `PYTHONPATH=":"` .
