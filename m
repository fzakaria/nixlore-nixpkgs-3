From: "yakman2020" <yakman2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Tue, 13 Oct 2020 16:48:47 +0000
Message-ID: <20836.c707873528@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-707873528
X-GitHub-Login: yakman2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would like to know how the original question resolved itself, if it has.
Using nix to do high security payloads seems a natural application since there is a deterministic, therefore verifiable path between the source, build process and tools. Hence an audit of that process is an actual, not formal thing, with nothing left to trust.

But it has been suggested by some folks that there is risk in what they view as a highly informal system, compared to, say, ubuntu package repo, where trust the trust model is really trust of the organisation rather than the build process.  

Is there some writeup on that subject I could reference that could put these concerns to rest?   If not, could I help to create one?
