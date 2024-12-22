From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Sun, 22 Dec 2024 15:11:00 +0000
Message-ID: <60396.c2558487582@nixpkgs.nixlore.dev>
In-Reply-To: <60396@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#issuecomment-2558487582
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add some kind of test with assert that can be built and check each case that this should handle?

Something like a derivation that brings two folders that have different conflict scenarios and a assert to check in the output if the right stuff happened.
