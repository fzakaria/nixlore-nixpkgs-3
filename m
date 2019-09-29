From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Sun, 29 Sep 2019 15:25:39 +0000
Message-ID: <69834.c536312633@nixpkgs.nixlore.dev>
In-Reply-To: <69834@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#issuecomment-536312633
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning
Yep, makes total sense, I'm new to this nix world, but I think I got it how this works now.
I created the patch with the diff, let me know if something is missing.

One question, how do you test this and know that some libs needs absolutePath? I'm just running `nix-build -A 'gnomeExtensions.drop-down-terminal'` to check if everything its alright
