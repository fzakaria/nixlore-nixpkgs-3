From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Force no undefined symbols in shared libraries by default
Date: Sun, 03 Apr 2016 14:14:39 +0000
Message-ID: <14379.c204984384@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379#issuecomment-204984384
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check if #12895 has the same effect? I think bindnow (`ld -z now`) should essentially do the same, i.e. fail hard if there are missing libraries.
