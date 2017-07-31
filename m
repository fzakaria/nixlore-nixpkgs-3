From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert libs to a fixed-point
Date: Mon, 31 Jul 2017 11:55:10 +0000
Message-ID: <27797.c319046420@nixpkgs.nixlore.dev>
In-Reply-To: <27797@nixpkgs.nixlore.dev>
References: <27797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27797#issuecomment-319046420
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: after clarification on IRC what this PR actually improves:

> gchristensen: a concrete example is lib.strings.tail exists because of https://github.com/NixOS/nixpkgs/pull/27797/files#diff-c6f540a4f3bfa4b0e8b6bafd4cd54e8bR11
> gchristensen: another gross thing is types.nix has types = {} inside it
