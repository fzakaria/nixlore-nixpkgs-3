From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: 0.8.0 -> 0.8.1
Date: Wed, 03 Oct 2018 01:14:52 +0000
Message-ID: <47651.c426481265@nixpkgs.nixlore.dev>
In-Reply-To: <47651@nixpkgs.nixlore.dev>
References: <47651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47651#issuecomment-426481265
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the failure locally, and the easiest fix seems to be just to disable the checks (which is what 0.8.0 did).

However, I noticed that the compiled package doesn't include the version number in the binary correctly, so I want to fix that before I update this PR.  (See https://github.com/avh4/elm-format/pull/559 )
