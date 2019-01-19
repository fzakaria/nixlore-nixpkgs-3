From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Add ssh backdoor to VM tests infrastructure."
Date: Sat, 19 Jan 2019 18:32:53 +0000
Message-ID: <54330.c455804213@nixpkgs.nixlore.dev>
In-Reply-To: <54330@nixpkgs.nixlore.dev>
References: <54330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54330#issuecomment-455804213
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I was under the impression that the issue with tests was fixed. Let's do it the workaround way for now.

@grahamcofborg build nixosTests.login
