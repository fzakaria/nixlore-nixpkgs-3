From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ncursesw compatibility link also for includes
Date: Mon, 27 May 2013 16:00:26 +0000
Message-ID: <555.c18505107@nixpkgs.nixlore.dev>
In-Reply-To: <555@nixpkgs.nixlore.dev>
References: <555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555#issuecomment-18505107
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, I believe this merge changed stdenv... I understand that this dependency chain is a bit unexpected here, and it could (and probably should) be avoided (gcc -> texinfo -> ncurses).
