From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kgpg: Added gnupg1 as runtime dependency
Date: Sun, 30 Apr 2017 20:05:23 +0000
Message-ID: <25356.c298253652@nixpkgs.nixlore.dev>
In-Reply-To: <25356@nixpkgs.nixlore.dev>
References: <25356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25356#issuecomment-298253652
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagatedUserEnvPkgs` might be more appropriate, but similarly to `propagatedBuildInputs` it depends on the consumer having knowledge of that mechanism (like `buildEnv`).
