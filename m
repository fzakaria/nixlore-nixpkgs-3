From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Sat, 26 Dec 2015 23:50:25 +0000
Message-ID: <11798.c167371887@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167371887
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, I should have recognized that. I'm actually not sure which specific reference in `stdenv` is causing the trouble. I've ag'ed through the `stdenv` store path in the error message, but there's no `bootstrap-tools` path there, so I'm guessing it's a transitive dep but I'm not sure of an easy(-ish) way of tracking it down.
