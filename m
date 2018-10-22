From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Mon, 22 Oct 2018 15:04:57 +0000
Message-ID: <48733.c431862089@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431862089
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/mesa/mesa/commit/83ea8dd99bb16e5d9bb880e64cd2047abc536b70#6ab322842dcea8eb54ec156adebb56a70bf10ace_115_125

Am I crazy, or will this just take the first byte of the sha1?  That seems like a terrible idea.  I don't even really like the idea of taking the first uint32_t, but it seems like that was the intention.
