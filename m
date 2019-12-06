From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin-node cannot start
Date: Fri, 06 Dec 2019 00:06:49 +0000
Message-ID: <70930.c562373938@nixpkgs.nixlore.dev>
In-Reply-To: <70930@nixpkgs.nixlore.dev>
References: <70930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70930#issuecomment-562373938
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl was bumped to 5.30.1 in #73954.
Tests work in #74935, so I assume it's fixed in master.

@volth, wdyt about backporting #73954 to 19.09 to fix munin there?
