From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix compilation of language-glsl.
Date: Sun, 10 May 2015 17:55:11 +0000
Message-ID: <7791.c100675571@nixpkgs.nixlore.dev>
In-Reply-To: <7791@nixpkgs.nixlore.dev>
References: <7791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7791#issuecomment-100675571
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, applying these kind of patches in Nixpkgs is not the right way to handle build errors. The right way is to fix build errors on _Hackage_.
