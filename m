From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simp_le is broken on nixos-unstable-small
Date: Sun, 25 Mar 2018 23:27:16 +0000
Message-ID: <37689.c376012503@nixpkgs.nixlore.dev>
In-Reply-To: <37689@nixpkgs.nixlore.dev>
References: <37689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37689#issuecomment-376012503
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: Ah, okay, so this actually is a problem with the test itself, because we don't use an intermediate certificate there, fixing...
