From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix search doesn't give any results
Date: Wed, 16 Oct 2019 23:23:22 +0000
Message-ID: <70054.c542931165@nixpkgs.nixlore.dev>
In-Reply-To: <70054@nixpkgs.nixlore.dev>
References: <70054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70054#issuecomment-542931165
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case this was caused by a faulty overlay. Once I removed that I was able to run `nix search -u` with success.
