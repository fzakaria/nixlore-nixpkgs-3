From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Tue, 06 Aug 2019 19:23:05 +0000
Message-ID: <66187.c518808350@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-518808350
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WilliButz I don't understand your question. `xlock` isn't failing, it just wasn't installed. And I consider that a bug, because it means that what `xautolock` is used for (locking the screen) *does not work out of the box.*

@Ma27 Which "it" works perfectly? Does it install `xlock` so that locking the screen works?
