From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sun, 04 Mar 2018 11:58:51 +0000
Message-ID: <36229.c370223427@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370223427
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa, right. This exactly my point in

> It's shorter than your shortest `packageOverrides` thing with `null`s and it can also properly check any deps between flags (which `.override` fails to do and `null`s forbid you to even think about, btw).

`null`s are evil.
