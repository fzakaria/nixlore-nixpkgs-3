From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.15 -> 10.3.17
Date: Thu, 01 Aug 2019 17:21:49 +0000
Message-ID: <63355.c517380946@nixpkgs.nixlore.dev>
In-Reply-To: <63355@nixpkgs.nixlore.dev>
References: <63355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63355#issuecomment-517380946
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the current build error on macOS it could be that openssl has to be appear later in the linker flags as the linker does not pick-up all symbols. cc @matthewbauer @LnL7
