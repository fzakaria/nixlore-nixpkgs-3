From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix bad patch and fix run-time dependency on gcc
Date: Sat, 06 Jul 2019 19:58:48 +0000
Message-ID: <64395.c508950197@nixpkgs.nixlore.dev>
In-Reply-To: <64395@nixpkgs.nixlore.dev>
References: <64395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64395#issuecomment-508950197
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm uncertain about second commit which adds a sanity check `isScript` because it adds more to already bloated `postInstall` script. Maybe `postInstall` should be refactored, but I'm not ready for that.
