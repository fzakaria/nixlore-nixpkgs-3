From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not evaluate
Date: Sat, 25 Nov 2017 15:45:36 +0000
Message-ID: <31884.c346948323@nixpkgs.nixlore.dev>
In-Reply-To: <31884@nixpkgs.nixlore.dev>
References: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884#issuecomment-346948323
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c on second thought, yes, probably tryEval would suite my needs. I'd just ignore non-evaluating expressions. But I really do want for `.override` to work, and making it work for all packages makes great progress towards full nixpkgs evaluation.

It will still be unbuildable, which is reasonable.
