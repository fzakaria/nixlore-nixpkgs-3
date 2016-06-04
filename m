From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress expression should set `dontPatchELF = true`
Date: Sat, 04 Jun 2016 01:05:33 +0000
Message-ID: <15969.c223726963@nixpkgs.nixlore.dev>
In-Reply-To: <15969@nixpkgs.nixlore.dev>
References: <15969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15969#issuecomment-223726963
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, why can it be a problem? I usually leave it (setting `dontStrip = true` meanwhile) to clean unused RPATH entries.
