From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kgpg: Added gnupg1 as runtime dependency
Date: Sun, 30 Apr 2017 19:58:20 +0000
Message-ID: <25356.c298253271@nixpkgs.nixlore.dev>
In-Reply-To: <25356@nixpkgs.nixlore.dev>
References: <25356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25356#issuecomment-298253271
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagatedBuildInputs` is not the right tool for this job, it has to do with the build environment. Wrapping is a more common approach to making sure a given command is available at runtime.
