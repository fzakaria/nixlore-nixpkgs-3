From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagainijisho: fix build with sqlite 3.54
Date: Mon, 21 Dec 2026 19:50:47 +0000
Message-ID: <605401.c7924508929@nixpkgs.nixlore.dev>
In-Reply-To: <605401@nixpkgs.nixlore.dev>
References: <605401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605401#issuecomment-7924508929
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this crashes on startup for me  (wayland)

❯ tagainijisho 
fish: Job 1, 'tagainijisho' terminated by signal SIGSEGV (Address boundary error)
