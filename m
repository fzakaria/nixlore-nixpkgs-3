From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress expression should set `dontPatchELF = true`
Date: Fri, 03 Jun 2016 22:46:11 +0000
Message-ID: <15969.c223712473@nixpkgs.nixlore.dev>
In-Reply-To: <15969@nixpkgs.nixlore.dev>
References: <15969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15969#issuecomment-223712473
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an actual problem? The `patchelf` setup hook removes entries in the rpath that appear redundant, so it's not clear to me that it _inherently_ conflicts with setting the rpath manually (though it's obvious that it _can_).
