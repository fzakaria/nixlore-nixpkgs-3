From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBox fails to build on 18.03 - complains about pgsql
Date: Wed, 27 Sep 2017 20:14:23 +0000
Message-ID: <29870.c332641701@nixpkgs.nixlore.dev>
In-Reply-To: <29870@nixpkgs.nixlore.dev>
References: <29870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29870#issuecomment-332641701
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if I'm misreading but the log output indicates it's PHP that's failing to build, likely because of https://github.com/NixOS/nixpkgs/commit/b0280f598e4b3f6ebf33ad2115734e4735df443a (now reverted on master https://github.com/NixOS/nixpkgs/commit/6b05651c20fd0d73b11f8ab1f4ca984c1fd9fce8)
