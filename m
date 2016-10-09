From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix device wait in containers
Date: Sun, 09 Oct 2016 14:07:11 +0000
Message-ID: <19128.c252488381@nixpkgs.nixlore.dev>
In-Reply-To: <19128@nixpkgs.nixlore.dev>
References: <19128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19128#issuecomment-252488381
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for the catch! the extraVeth test is failing in this PR, but also on last nixos-unstable-small. so there is #19391.

Apart from that, the container tests work here.
