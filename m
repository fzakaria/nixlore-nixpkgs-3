From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Sun, 21 Oct 2018 10:11:34 +0000
Message-ID: <48664.c431655793@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-431655793
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd keep ```postgresql100```

But Postgresql100 points to 10.5! I don't think that's very good naming at all.

> If you insist on renaming, there are 2 things to consider
>  * old name is to be added to ```aliases.nix``` in order not to break user code which uses the old name.

Happy to do this.

>  * why not to rename to ```postgresql_10``` ? ```small-L``` following by ```1``` is not very readable: ![](http://i.imgur.com/HIxqkTw.png)

Because that would be inconsistent with the rest of nixpkgs. This is less of an issue with nixpkgs and more of an issue with your choice of font!
