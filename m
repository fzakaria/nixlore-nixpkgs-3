From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: patch for some more CVEs, fix patch urls
Date: Sun, 06 Nov 2016 10:53:25 +0000
Message-ID: <20206.c258673298@nixpkgs.nixlore.dev>
In-Reply-To: <20206@nixpkgs.nixlore.dev>
References: <20206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20206#issuecomment-258673298
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Anyway, https://github.com/NixOS/nixpkgs/pull/20206/commits/afc08428f778e1141a548389775396deaca81dfa was rewritten to use fetchurls everywhere. I would revert previous messy patches and cherry-pick that. But the current state works too, albeit is not as pretty.
