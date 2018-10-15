From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webassemblyjs tool suite: init at 1.7.8
Date: Mon, 15 Oct 2018 14:57:30 +0000
Message-ID: <45225.c429887621@nixpkgs.nixlore.dev>
In-Reply-To: <45225@nixpkgs.nixlore.dev>
References: <45225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45225#issuecomment-429887621
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intuitively the HTTPS isn't *that* important, though, as it's going to (I guess) be built by hydra, which has no need for confidentiality, and it's protected by sha*sum anyway :)
