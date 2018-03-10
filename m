From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 12.0.85001 -> 12.0.90041
Date: Sat, 10 Mar 2018 19:47:12 +0000
Message-ID: <36673.c372060009@nixpkgs.nixlore.dev>
In-Reply-To: <36673@nixpkgs.nixlore.dev>
References: <36673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36673#issuecomment-372060009
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this version works for you? I just applied the patch locally and it seems the client can't contact the daemon.
It always displays the "launch daemon as root" message. I have `teamviewer.enable = true` and the teamviewerd service is running.
