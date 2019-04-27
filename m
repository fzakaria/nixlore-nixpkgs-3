From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubicsdr: init at 0.2.5
Date: Sat, 27 Apr 2019 17:42:53 +0000
Message-ID: <60337.c487305974@nixpkgs.nixlore.dev>
In-Reply-To: <60337@nixpkgs.nixlore.dev>
References: <60337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60337#issuecomment-487305974
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to resolve #60331 before merging this. Without wxWidgets 3.1.2, it gets an OpenGL error at startup ~~and does not function~~ [seems to still work in spite of that error].
