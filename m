From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Haskell Package Yesod to 1.4
Date: Mon, 06 Oct 2014 07:19:42 +0000
Message-ID: <4391.c57981813@nixpkgs.nixlore.dev>
In-Reply-To: <4391@nixpkgs.nixlore.dev>
References: <4391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4391#issuecomment-57981813
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis will have to compile every dependency not in the channel and every package that depends on your changes somehow on top of the package itself so it's not unusual for it to time out. I would not worry about that too much.
