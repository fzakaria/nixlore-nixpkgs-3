From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] J addons
Date: Sat, 09 May 2020 14:57:00 +0000
Message-ID: <87376.c626188371@nixpkgs.nixlore.dev>
In-Reply-To: <87376@nixpkgs.nixlore.dev>
References: <87376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87376#issuecomment-626188371
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I believed `install` command can create intermediate directories, was I wrong? And maybe that copying part could also be generated as `copy-addons.sh` so that the update makes sure it is in sync and then the expression just goes `sh ${./copy-addons.sh}`?
