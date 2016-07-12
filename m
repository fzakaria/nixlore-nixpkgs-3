From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Terraria server service
Date: Tue, 12 Jul 2016 10:30:31 +0000
Message-ID: <16832.c232001082@nixpkgs.nixlore.dev>
In-Reply-To: <16832@nixpkgs.nixlore.dev>
References: <16832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16832#issuecomment-232001082
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the server save the world state upon killing the tmux session (`systemctl stop terraria`)?
Also the group looks unused to me, I'd either remove it or at least add the user to it.
