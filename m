From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] trunk-combined fails to evaluate
Date: Thu, 10 Jan 2019 14:51:36 +0000
Message-ID: <53751.c453122066@nixpkgs.nixlore.dev>
In-Reply-To: <53751@nixpkgs.nixlore.dev>
References: <53751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53751#issuecomment-453122066
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's possible (without any tangible proof) that we were at a tipping point, and things need to be verified with regards to memory consumption and that task. The addition of aarch64 as a supported system will need this to be fixed, since the change was backtracked until it works. What's been done is to add it as a limited supported platform, which adds some overhead, but AFAICT much less than evaluating the whole aarch64 release set.
