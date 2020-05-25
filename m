From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Mon, 25 May 2020 02:07:28 +0000
Message-ID: <88821.c633341632@nixpkgs.nixlore.dev>
In-Reply-To: <88821@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#issuecomment-633341632
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "No license provided" isn't the same as "public domain", it's actually the opposite. Things are "all rights reserved" by default; to release something into the public domain requires an explicit waiver of automatic copyright protection (and even then it's only valid in some jurisdictions).

I wasn't aware of that. Interesting. Since I don't actually see any mention of MIT in the project, should we just go with `unfree`?

> I think the best approach here is probably to take a `baseRom` argument that replaces the `requireFile` expression if it's not `null` so that people can override it if they want. The existing default seems fine to me, especially if it's used in existing packages for proprietary software (I hadn't seen `requireFile` used before).

Apologies, but I'm quite a beginner at nix. how would i go about doing that? I can't seem to figure it out without encountering infinite recursion.
