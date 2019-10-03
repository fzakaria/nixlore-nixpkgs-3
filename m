From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Date: Thu, 03 Oct 2019 04:21:41 +0000
Message-ID: <70301.c537779159@nixpkgs.nixlore.dev>
In-Reply-To: <70301@nixpkgs.nixlore.dev>
References: <70301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70301#issuecomment-537779159
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this issue is related to 
https://github.com/NixOS/nixpkgs/issues/69547

Fix https://github.com/NixOS/nixpkgs/commit/f99bdb2b615da434e0f2814a5924a2aa6a7a1f66

But after 6 days issue is still persists :(
