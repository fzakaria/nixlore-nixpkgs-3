From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.genvalidity-hspec: don't run tests
Date: Wed, 09 Jan 2019 07:40:49 +0000
Message-ID: <53682.c452600880@nixpkgs.nixlore.dev>
In-Reply-To: <53682@nixpkgs.nixlore.dev>
References: <53682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53682#issuecomment-452600880
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, this is not the right fix! This problem causes certain parts of the package to crash. It is a forward incompatibility. I'm releasing a fix today.
