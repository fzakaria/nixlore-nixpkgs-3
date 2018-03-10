From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 12.0.85001 -> 12.0.90041
Date: Sat, 10 Mar 2018 21:22:58 +0000
Message-ID: <36673.c372068272@nixpkgs.nixlore.dev>
In-Reply-To: <36673@nixpkgs.nixlore.dev>
References: <36673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36673#issuecomment-372068272
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I take that back. Seems like the local `~/.local/share/teamviewer*` installation isn't compatible with the previous version. One has to remove this location to have the new teamviewer version work as expected.
