From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 2.11.5 -> 3.0.3
Date: Mon, 26 Oct 2015 12:02:09 +0000
Message-ID: <10620.c151112237@nixpkgs.nixlore.dev>
In-Reply-To: <10620@nixpkgs.nixlore.dev>
References: <10620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10620#issuecomment-151112237
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be possible to have separate modules for postfix 2.x and 3.x so that we can have an update path to 3.x without possibly breaking the systems of people who depend on 2.x?
