From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replacement of openssl with libressl with a overlay results in infinite recursion
Date: Mon, 09 Jan 2023 21:03:20 +0000
Message-ID: <62589.c1376310390@nixpkgs.nixlore.dev>
In-Reply-To: <62589@nixpkgs.nixlore.dev>
References: <62589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62589#issuecomment-1376310390
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overlaying boostrap packages often results in infinite recursions and they're hard to fix without making lots of conditionals.

this is just how overlays are supposed work and nothing we can do about it
