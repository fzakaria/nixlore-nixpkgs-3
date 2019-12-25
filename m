From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver update to 0.26
Date: Wed, 25 Dec 2019 06:44:13 +0000
Message-ID: <76464.c568850667@nixpkgs.nixlore.dev>
In-Reply-To: <76464@nixpkgs.nixlore.dev>
References: <76464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76464#issuecomment-568850667
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any opinion @das-g ?

IMO upstream should try to be more source-based downstream friendly, but I don't see how that mine opinion helps us here in any way. :stuck_out_tongue_closed_eyes:

> It doesn't seem like a good idea to clone the whole mozilla megarepo to get the source so perhaps the only way to unstick this issue is to package the binary instead.

Is that the only feasible way? Packaging binaries when the source code is available always feels kinda icky to me. Could we e.g. fetch just the relevant information from the mega-repo (Is that only the `Cargo.lock` file, or is there more to it?) and use it to check out the right revision of the geckodriver repo?
