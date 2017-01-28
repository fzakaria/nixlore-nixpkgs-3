From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl::List-Compare: 0.39 -> 0.53
Date: Sat, 28 Jan 2017 18:10:25 +0000
Message-ID: <22234.c275864246@nixpkgs.nixlore.dev>
In-Reply-To: <22234@nixpkgs.nixlore.dev>
References: <22234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22234#issuecomment-275864246
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that is strange. Instead of your patch, though, I replaced the expression with the output of `nix-generate-from-cpan List::Compare` in 44eedb927a246706e98cb286a63ada032020b613. I hope it will work better for you know. Let me know if it doesn't and thanks for the report!
