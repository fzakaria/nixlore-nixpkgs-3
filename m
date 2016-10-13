From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.options: automatically generate example for booleans
Date: Thu, 13 Oct 2016 12:09:27 +0000
Message-ID: <18816.c253495224@nixpkgs.nixlore.dev>
In-Reply-To: <18816@nixpkgs.nixlore.dev>
References: <18816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18816#issuecomment-253495224
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @nbp @shlevy do you have an opinion on this?
imo example values for `boolean` and `enum` add little value because the `type` already contains the examples - but since many options provide an example we may as well provide it everywhere.

we could remove all explicit `example`s from `boolean` declarations with this pr. i'm not sure if this is wanted though.
