From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee fails to keep GPU awake
Date: Sat, 04 Jan 2020 22:23:25 +0000
Message-ID: <76932.c570824935@nixpkgs.nixlore.dev>
In-Reply-To: <76932@nixpkgs.nixlore.dev>
References: <76932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76932#issuecomment-570824935
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preferred way is probably just to add a patch to the derivation that disables it but for now you can just add an overlay and include a patch it in via `sed` in `postFixup`.
