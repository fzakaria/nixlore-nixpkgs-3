From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress expression should set `dontPatchELF = true`
Date: Sat, 04 Jun 2016 16:37:39 +0000
Message-ID: <15969.c223765214@nixpkgs.nixlore.dev>
In-Reply-To: <15969@nixpkgs.nixlore.dev>
References: <15969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15969#issuecomment-223765214
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Yes, this can be a problem, but I've used `--add-needed` to fix this more granularly... unless I'm lazy. Anyway, @michalrus, is there any problem with Dwarf Fortress which needs this fix?
