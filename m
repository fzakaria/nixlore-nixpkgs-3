From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Eliom 6 and various OCaml package updates
Date: Fri, 06 Jan 2017 11:07:08 +0000
Message-ID: <21261.c270882601@nixpkgs.nixlore.dev>
In-Reply-To: <21261@nixpkgs.nixlore.dev>
References: <21261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21261#issuecomment-270882601
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I built and tested `  jackline`   and it is broken, e. g. the cursor is off in the password prompt and it crashes with a bad descriptor error upon hitting any keys. I haven't worked out the reason yet though.

Edit: Upon first look it seems like the “fixed” pattern matches just don't work.
