From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] petsc: init at 3.7.6
Date: Sat, 26 Aug 2017 13:46:40 +0000
Message-ID: <28368.c325129072@nixpkgs.nixlore.dev>
In-Reply-To: <28368@nixpkgs.nixlore.dev>
References: <28368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28368#issuecomment-325129072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you take a look at $out/bin. There are scripts with broken shebangs like ' /bin/csh' and windows binaries inside and unrelated files like `./bin/uncrustify.cfg`
