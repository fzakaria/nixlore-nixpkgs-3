From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 17 Apr 2018 17:19:58 +0000
Message-ID: <38639.c382073462@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-382073462
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg indicated that this PR itself is fine, or at least *more* fine than continued use of `lib.enableIfAvailable`. So let's write the docs (maybe I'll get to that), merge this, and continue deciding the fate of `lib.enableIfAvailable` somewhere else. I think this is is a good change on its own, whether or not `lib.enableIfAvailable` stays.
