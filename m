From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: How to check that "all depending packages build"
Date: Mon, 04 Nov 2019 09:51:01 +0000
Message-ID: <72403.c549282232@nixpkgs.nixlore.dev>
In-Reply-To: <72403@nixpkgs.nixlore.dev>
References: <72403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72403#issuecomment-549282232
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review will evaluate all of nixpkgs before and after the changes. Then for the the derivations that differ, it will build them, effectively testing all derivations what get recursed into.
