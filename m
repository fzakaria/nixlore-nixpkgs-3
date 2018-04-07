From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Sat, 07 Apr 2018 18:08:40 +0000
Message-ID: <38522.c379488412@nixpkgs.nixlore.dev>
In-Reply-To: <38522@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#issuecomment-379488412
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was concerned about evaluation time. result: it doesn't affect `time nix-env -qa >/dev/null` (around 6s on my laptop).
