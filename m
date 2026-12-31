From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Thu, 31 Dec 2026 11:11:25 +0000
Message-ID: <472828.c8252330246@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-8252330246
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These “records” are meant for legacy built processes like SLSA3 where people don’t know the provenance of their dependencies nor have hermetic builds. So there is a need of some “record” of what happened as a proxy record to tell how something was produced.

But nix goes way further than these legacy systems like SLSA compliant build pipelines. The derivation *is* the build recipe. And it’s complete by definition due to hermeticity
