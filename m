From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: how to mkDerivation with no srcs
Date: Thu, 04 May 2017 19:43:44 +0000
Message-ID: <23971.c299288938@nixpkgs.nixlore.dev>
In-Reply-To: <23971@nixpkgs.nixlore.dev>
References: <23971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23971#issuecomment-299288938
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like the consensus is that `runCommand` is the way to go here, so withdrawing this and putting in issue #25507 instead.
