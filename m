From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: Build failure due to patch hashes
Date: Sat, 29 Apr 2017 09:00:13 +0000
Message-ID: <25314.c298156965@nixpkgs.nixlore.dev>
In-Reply-To: <25314@nixpkgs.nixlore.dev>
References: <25314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25314#issuecomment-298156965
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a case of https://github.com/NixOS/nixpkgs/issues/25154 Could you try updating your nixpkgs, or cherry picking https://github.com/NixOS/nixpkgs/commit/814772e93e1dd38d0a097521296350e7e0be4926 and see if that helps?
