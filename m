From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `nixos-latest` channel
Date: Tue, 28 Jun 2022 21:26:02 +0000
Message-ID: <21340.c1169258899@nixpkgs.nixlore.dev>
In-Reply-To: <21340@nixpkgs.nixlore.dev>
References: <21340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21340#issuecomment-1169258899
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wann note, that it would be pretty easy for anyone in the community to maintain a fork of nixpkgs with an auto-updated branch which has exactly this behavior. Wouldn‘t work with the channel system, but would work e.g. for flake users.

Doing this semi-officially would not give users very high stability expectations but it might be nice for people who want this and know what they are doing.

Of course relying on a fork of nixpkgs has security implications, not sure how to deal with that.
