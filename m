From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mycli fails to install
Date: Fri, 15 Mar 2019 14:16:01 +0000
Message-ID: <57093.c473302439@nixpkgs.nixlore.dev>
In-Reply-To: <57093@nixpkgs.nixlore.dev>
References: <57093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57093#issuecomment-473302439
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had the same problem with `pgcli` some days ago: #57402

There's a PR filed against upstream that should fix it: https://github.com/dbcli/mycli/pull/711
I'll check if this fixes the Nix package as well.
