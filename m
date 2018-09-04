From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findlib: make scripts using `#use "topfind"` work
Date: Tue, 04 Sep 2018 18:07:16 +0000
Message-ID: <45799.c418464459@nixpkgs.nixlore.dev>
In-Reply-To: <45799@nixpkgs.nixlore.dev>
References: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799#issuecomment-418464459
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m starting to wonder whether this is a good thing to do (to rewrite source code so as to turn relative paths into absolute ones). It does not really help.

Thinking aloud: maybe a way to address this issue would be to acknowledge that `findlib` belongs to OCaml and ship `topfind` & co. as part of the standard library…
