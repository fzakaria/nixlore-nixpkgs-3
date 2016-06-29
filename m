From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvish: init at 0.1
Date: Wed, 29 Jun 2016 04:34:25 +0000
Message-ID: <16329.c229253971@nixpkgs.nixlore.dev>
In-Reply-To: <16329@nixpkgs.nixlore.dev>
References: <16329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16329#issuecomment-229253971
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems hydra [fails](https://hydra.nixos.org/build/37167906) due to a cycle in darwin. I have added PR #16589 to disable it in darwin.
