From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.Apache-AuthCookie: init at 3.27
Date: Mon, 06 Aug 2018 08:56:48 +0000
Message-ID: <44437.c410637637@nixpkgs.nixlore.dev>
In-Reply-To: <44437@nixpkgs.nixlore.dev>
References: <44437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44437#issuecomment-410637637
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You did run nix without sandboxing enabled. Inside the sandbox there is no /etc/protocols, which the test loaded.
