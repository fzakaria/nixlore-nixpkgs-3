From: "thedebugger" <thedebugger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the bash patch 42 hash as it change upstream
Date: Tue, 15 Dec 2015 21:43:49 +0000
Message-ID: <11751.c164906611@nixpkgs.nixlore.dev>
In-Reply-To: <11751@nixpkgs.nixlore.dev>
References: <11751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11751#issuecomment-164906611
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin In general I agree, but in this particular case the error is in upstream - the bash patch shouldn't change after it was released. They should have released a new patch (maybe 43?) to fix that. And thanks for providing the feedback! It is nice to get a quick feedback from the nix community.
