From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: Propagate build inputs, add $LDFLAGS
Date: Sun, 06 Oct 2019 16:41:51 +0000
Message-ID: <70466.c538764744@nixpkgs.nixlore.dev>
In-Reply-To: <70466@nixpkgs.nixlore.dev>
References: <70466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70466#issuecomment-538764744
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildFHSUserEnv` is for software that we can't patch. This is not the case for `vlang`.
