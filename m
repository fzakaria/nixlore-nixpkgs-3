From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: update to 0.10 release
Date: Mon, 12 May 2014 17:37:56 +0000
Message-ID: <2398.c42863102@nixpkgs.nixlore.dev>
In-Reply-To: <2398@nixpkgs.nixlore.dev>
References: <2398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2398#issuecomment-42863102
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar - Oh, I thought the rustc binary would be patched & stripped during the snapshot derivation's fixup phase. It sounds like that's not the case though, so I've amended the commit.
