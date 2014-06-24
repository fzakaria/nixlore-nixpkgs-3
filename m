From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate service: allow customisation
Date: Tue, 24 Jun 2014 09:39:54 +0000
Message-ID: <2963.c46951168@nixpkgs.nixlore.dev>
In-Reply-To: <2963@nixpkgs.nixlore.dev>
References: <2963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2963#issuecomment-46951168
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I'll change it to use `extraFlags` but I'll leave the option for `--output` `--localuser` as we provided those by default and we'd like to customise them. They are also unlikely to change.
