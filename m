From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Apply packageOverrides package-by-package
Date: Tue, 01 Mar 2016 14:52:58 +0000
Message-ID: <9400.c190754558@nixpkgs.nixlore.dev>
In-Reply-To: <9400@nixpkgs.nixlore.dev>
References: <9400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9400#issuecomment-190754558
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it doesn't do anything to the builds, those are unchanged. I guess it might have done something to the evaluator; there seem to be a lot of aborted and queued builds. I can't say I'm surprised though, reverts seem to be the Nix development style.
