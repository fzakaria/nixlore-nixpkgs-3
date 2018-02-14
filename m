From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx module: fails to generate config containing non ascii characters
Date: Wed, 14 Feb 2018 19:36:33 +0000
Message-ID: <22883.c365720646@nixpkgs.nixlore.dev>
In-Reply-To: <22883@nixpkgs.nixlore.dev>
References: <22883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22883#issuecomment-365720646
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn what's the state of this? The upstream issue sounds like there's no bug.

> Have same error

@BjornMelgaard Which error? The commit was reverted 9 months before you posted, so not sure what you're referring to.

I would really like to get formatted nginx configs, it's very hard to debug a running nginx and figure out why it reacts a certain way using just SSH to the server when it's all on one level.

And the formatting should probably be made optional, so that those that don't like it are also accomodated for: https://github.com/NixOS/nixpkgs/commit/e362a3d5c94ba379d428fbd2cc40470719a61556#commitcomment-20787179
