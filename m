From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Mon, 14 Dec 2020 10:57:27 +0000
Message-ID: <56985.c744360377@nixpkgs.nixlore.dev>
In-Reply-To: <56985@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#issuecomment-744360377
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for some reason it seems like it’s very hard to create.

Appearances can be deceiving. I'm thinking a combination of learned helplessness and lack of urgency.

`cleanSourceWith` is about [three years old](https://github.com/NixOS/nixpkgs/pull/33312/files). Took another [21 months](https://github.com/NixOS/nixpkgs/pull/67996) for another contributor to make `name` settable and then another [6 months](https://github.com/NixOS/nixpkgs/pull/83201) for yet another contributor to improve on that and solve the `name` problem by default. Meanwhile, I suspect everyone assumes that this is "core nixpkgs" or something and infer incorrectly from there. Nixpkgs _itself_ only uses `cleanSourceWith` _indirectly_ and only in 8 places.
