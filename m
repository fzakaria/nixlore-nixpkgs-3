From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Support more than 99 nodes in NixOS tests & export toHex and toBase
Date: Mon, 20 Jul 2020 11:42:27 +0000
Message-ID: <85635.c660976818@nixpkgs.nixlore.dev>
In-Reply-To: <85635@nixpkgs.nixlore.dev>
References: <85635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85635#issuecomment-660976818
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's better to assert that there aren't more than 99 nodes? If you have that many nodes you have a big problem, since it's going to be superslow and take a huge amount of memory.
