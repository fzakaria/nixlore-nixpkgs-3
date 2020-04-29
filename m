From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdc: init at 9.3.0
Date: Wed, 29 Apr 2020 17:20:41 +0000
Message-ID: <69144.c621349986@nixpkgs.nixlore.dev>
In-Reply-To: <69144@nixpkgs.nixlore.dev>
References: <69144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69144#issuecomment-621349986
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace This is also related to dlang. Can you also merge this one or is this special because it's gcc?

Yeah, this is special since it's a variant and we're touching cc-wrapper, which we should be careful with that. I'll see if @matthewbauer could maybe overlook it.
