From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: apply platform config to cross system
Date: Mon, 04 Jun 2018 12:26:41 +0000
Message-ID: <38818.c394336730@nixpkgs.nixlore.dev>
In-Reply-To: <38818@nixpkgs.nixlore.dev>
References: <38818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38818#issuecomment-394336730
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 I recently added https://github.com/NixOS/nixpkgs/commit/87a68c455e7a5475e2a899a6f956da521afec715. Is that enough for your custom kernel uses to avoid the need for setting `nixpkgs.config.platform`?
