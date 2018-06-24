From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run patchShebangs function also in patchPhase
Date: Sun, 24 Jun 2018 00:41:12 +0000
Message-ID: <5368.c399720361@nixpkgs.nixlore.dev>
In-Reply-To: <5368@nixpkgs.nixlore.dev>
References: <5368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5368#issuecomment-399720361
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, this is an old one. I don’t exactly understand the motivation of running it multiple times instead of only in the fixupPhase, which is the last phase.
