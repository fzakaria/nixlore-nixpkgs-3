From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: fix occasional hangs in parallel builds
Date: Mon, 30 Oct 2017 20:18:56 +0000
Message-ID: <30979.c340571281@nixpkgs.nixlore.dev>
In-Reply-To: <30979@nixpkgs.nixlore.dev>
References: <30979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30979#issuecomment-340571281
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing explicit (just `nix-build -A linux_latest`, typically on ARM), but AFAIK 'jobserver' is just GNU make's internal term for the algorithm for managing build parallelism.
