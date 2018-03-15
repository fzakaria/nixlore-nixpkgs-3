From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.xserver: fix defaults of X11
Date: Thu, 15 Mar 2018 16:52:31 +0000
Message-ID: <31268.c373446644@nixpkgs.nixlore.dev>
In-Reply-To: <31268@nixpkgs.nixlore.dev>
References: <31268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31268#issuecomment-373446644
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what the point of adding these assertions again? Do you still think it's worth potentially breaking many users over this? Are you going to commit to maintaining this and responding to newly discovered breakage? If you have little time, that's fine (I think that's the case for most NixOS Contributors, myself included), but if you want to make changes in something so critical as the X config, you better make sure that your changes work for everybody.

I think you misunderstood my point. Reverting is fine, the change was obviously a mistake, however I think that @aszlig made an important point by saying "but improving the type and description for the default options a bit to make it more clear what's the difference between none and "pick first"." This is the *only* thing I'd like to change as well before filing a PR.

As I said I can *try* it on the weekend (in case I have sufficient time), however it might be cool to hear if @nbp or @NeQuissimus have anything to add.
