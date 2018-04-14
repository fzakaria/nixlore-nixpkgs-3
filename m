From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubiks: init at 20070917
Date: Sat, 14 Apr 2018 17:38:14 +0000
Message-ID: <38803.c381346400@nixpkgs.nixlore.dev>
In-Reply-To: <38803@nixpkgs.nixlore.dev>
References: <38803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38803#issuecomment-381346400
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agreed, that's what I'm worried about - we need several patches ATM to keep it working and I fear that the number will grow with the time it lives in `nixpkgs` which *will* cause additional (and IMO avoidable) overload especially in the last weeks before a release.

It's absolutely *not* that I want to discourage @timokau's work, I'm just not sure if we actually want to add as many packages as possible and rather say no to some new packages (e.g. when they're way to old).
I don't know about the further context and status of this package, but are there any people reachable that could keep the project alive? I (personally) believe that such cases upstream needs to get their stuff fixed before we can make this available in our package set.
