From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Wed, 21 Aug 2019 08:49:12 +0000
Message-ID: <67076.c523362052@nixpkgs.nixlore.dev>
In-Reply-To: <67076@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#issuecomment-523362052
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

play-keeper should no longer be under "bin" or on $PATH. Only the wrapper should be run.
