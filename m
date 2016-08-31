From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuid-wrapper activation: Approximate atomicity
Date: Wed, 31 Aug 2016 10:47:11 +0000
Message-ID: <18126.c243727770@nixpkgs.nixlore.dev>
In-Reply-To: <18126@nixpkgs.nixlore.dev>
References: <18126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18126#issuecomment-243727770
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy so that would happen only in case of failure during the activationScript?

I'd just error out and instruct to delete it manually since it's hard to know what happened.
