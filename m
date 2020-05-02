From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Sat, 02 May 2020 18:53:15 +0000
Message-ID: <85930.c622998197@nixpkgs.nixlore.dev>
In-Reply-To: <85930@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#issuecomment-622998197
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both for the review!

Please hold off on merging for now, I've been trying to use it a bit more and identified another linker problem that can happen at runtime (involving `openssl` this time, there's some discussion about the same problem on #73810).
