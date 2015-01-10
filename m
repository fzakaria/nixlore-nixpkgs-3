From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does it make sense for propagatedBuildInputs to get written out in fixupPhase?
Date: Sat, 10 Jan 2015 00:28:55 +0000
Message-ID: <5483.c69425816@nixpkgs.nixlore.dev>
In-Reply-To: <5483@nixpkgs.nixlore.dev>
References: <5483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5483#issuecomment-69425816
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO having a separate `nix-support` output, and not having it be part of a phase at all (instead just hard-coding it in the generic builder) is the right thing to do here.
