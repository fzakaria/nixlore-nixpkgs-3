From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.29.1 -> 1.31.1
Date: Mon, 03 Dec 2018 23:23:35 +0000
Message-ID: <51475.c443909214@nixpkgs.nixlore.dev>
In-Reply-To: <51475@nixpkgs.nixlore.dev>
References: <51475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51475#issuecomment-443909214
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be enough to add `-U postgresql`  to the commands in the init script.
