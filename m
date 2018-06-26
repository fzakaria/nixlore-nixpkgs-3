From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update configuration-common.nix
Date: Tue, 26 Jun 2018 19:38:48 +0000
Message-ID: <42629.c400437127@nixpkgs.nixlore.dev>
In-Reply-To: <42629@nixpkgs.nixlore.dev>
References: <42629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42629#issuecomment-400437127
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti out of curiosity is there a way to disable the test for `osx` only ?
As a note, it is more convenient to ignore the test failures here because `language-puppet` (the main user of `filecache`) is not impacted by these test failures even on `os x`.
