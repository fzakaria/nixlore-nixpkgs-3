From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: set deepClone if leaveDotGit is set
Date: Sun, 15 Feb 2015 12:42:42 +0000
Message-ID: <5252.c74415928@nixpkgs.nixlore.dev>
In-Reply-To: <5252@nixpkgs.nixlore.dev>
References: <5252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5252#issuecomment-74415928
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I think it would be better to leave defaults alone, and instead expose a new deepClone parameter in fetchgit. (Closing this PR.)
