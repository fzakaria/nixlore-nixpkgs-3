From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Wed, 05 Aug 2015 09:40:05 +0000
Message-ID: <9073.c127935668@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-127935668
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this feature is nice, but I think it's a little bit... Well, for example. If I used it once and then I realized that I was wrong -> next `nixos-rebuild` will call this `init`? Maybe you can go deeper and implement some kind of user's dot files manager via `users.<user>.dotFiles = [list of files]`, or even use the same technique as we use in `environment.etc."file name"`?
