From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 4.1.1.0
Date: Mon, 24 Jun 2019 14:41:18 +0000
Message-ID: <63690.c505040137@nixpkgs.nixlore.dev>
In-Reply-To: <63690@nixpkgs.nixlore.dev>
References: <63690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63690#issuecomment-505040137
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michojel you may also consider adding `enableParallelBuilding = true` to the derivation.
@GrahamcOfBorg build megasync
