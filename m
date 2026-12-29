From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDA build
Date: Tue, 29 Dec 2026 10:28:27 +0000
Message-ID: <608174.c8182446220@nixpkgs.nixlore.dev>
In-Reply-To: <608174@nixpkgs.nixlore.dev>
References: <608174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608174#issuecomment-8182446220
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just kinda annoyed it's not patched yet, one of the reasons i like unstable is that it's less prone to nvidia problems but i guess now it's just a waiting game

So, the time a PR merged in `master` takes to propagate to the unstable channels (especially `nixos-unstable`) is not something we can do much about. Specific jobsets need to succeed before the channel is bumped and there's not an easy way to speed things up.

Now, on how long it took us to submit and merge the PR, well, this is also how it is. The NixOS CUDA team is ~3 core volunteer contributors who do their best to keep a lot of packages working and updated.
Also, it kind of was Christmas WE, so our availability was lower than usual.
When you face such an issue, feel free to report it in the nixos-cuda matrix channel and/or submit a PR if you feel like it. Any help is appreciated.

Sorry again for the disruption. Let's keep working together to make the whole ecosystem better.
