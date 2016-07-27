From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "phpfpm service: restructured pool configuration"
Date: Wed, 27 Jul 2016 10:21:49 +0000
Message-ID: <17285.c235546567@nixpkgs.nixlore.dev>
In-Reply-To: <17285@nixpkgs.nixlore.dev>
References: <17285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17285#issuecomment-235546567
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd personally prefer the implementation @zohl added, as it is heading towards a more declarative config. Obviously more options should/could be added in the future, I was actually going to look at the whole PHP config stuff after #15862 and #12895 are finished because we have to migrate some PHP sites to NixOS and it's easier to work with specific configuration options especially when mapping over pools and merging defaults etc. instead of working with strings.
