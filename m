From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uberwriter: init at 2019-11-29 (and update dependency pypandoc to unstable)
Date: Thu, 19 Dec 2019 10:17:10 +0000
Message-ID: <75840.c567427288@nixpkgs.nixlore.dev>
In-Reply-To: <75840@nixpkgs.nixlore.dev>
References: <75840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75840#issuecomment-567427288
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked how dependencies are handled in `pypandoc`. `glibcLocales` doesn't seem to be necessary, so I removed it.

cc @bennofs @Twey
