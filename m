From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: Fix my mistakes
Date: Mon, 08 Jun 2020 03:28:41 +0000
Message-ID: <86283.c640342729@nixpkgs.nixlore.dev>
In-Reply-To: <86283@nixpkgs.nixlore.dev>
References: <86283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86283#issuecomment-640342729
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since fixed the issue in a239864fc610ff7738c5a8af2a7be25a0af4a28b. I wouldn't be surprised if it was still user the wrong `ld`, but somehow successfully, before---FWIW I can't imagine how before this fix the build was passing "for the right reasons".
