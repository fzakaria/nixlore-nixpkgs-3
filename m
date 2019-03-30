From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlib: improve AVX configuration
Date: Sat, 30 Mar 2019 18:19:52 +0000
Message-ID: <56786.c478273901@nixpkgs.nixlore.dev>
In-Reply-To: <56786@nixpkgs.nixlore.dev>
References: <56786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56786#issuecomment-478273901
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging for now. Until we have a proper hardware feature detection implemented, this should be the best solution for now as it ensures that the package is buildable on all Hydra builders and you don't need to build it locally if i.e. a KVM is used to build `dlib` by Hydra.

I didn't get any further objections during the last two weeks, so this should be fine. As soon as a better detection mechanism is implemented, I'll fix `dlib` accordingly.
