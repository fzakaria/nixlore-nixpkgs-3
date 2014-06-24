From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Is sl unfree or too free ? (licensing issue)
Date: Tue, 24 Jun 2014 16:54:02 +0000
Message-ID: <3072.c46997881@nixpkgs.nixlore.dev>
In-Reply-To: <3072@nixpkgs.nixlore.dev>
References: <3072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3072#issuecomment-46997881
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It's also possible. [Check it out!](https://github.com/fistonbettens/nixpkgs/compare/master.sl.inplace) You can merge either one.

@edolstra Could be, but `unfree` means an arbitrary unfree license whereas `free-other` includes only free licenses not covered by another more specific entry, so renaming it to `free` would be kind of a misnomer.
