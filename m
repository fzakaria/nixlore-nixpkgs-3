From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: add asciidoctor-bibliography
Date: Fri, 15 May 2020 13:05:34 +0000
Message-ID: <87882.c629224721@nixpkgs.nixlore.dev>
In-Reply-To: <87882@nixpkgs.nixlore.dev>
References: <87882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87882#issuecomment-629224721
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should probably be merged to staging (i'm switching my #87646 to that now)

i haven't tried the result, but since i think closure size was a concern for https://github.com/NixOS/rfcs/pull/64, this takes `asciidoctor`'s `nix path-info -S` from `337247856` to `374326416`
