From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trezor encrypt
Date: Sat, 11 May 2019 08:21:49 +0000
Message-ID: <58968.c491491074@nixpkgs.nixlore.dev>
In-Reply-To: <58968@nixpkgs.nixlore.dev>
References: <58968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58968#issuecomment-491491074
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found one bug in versiosn 0.1.1, so released 0.1.2. There is bug if you do not have set trezor's label. I will crash...

So now I rebased to latest master and squashed initial release to 0.1.2. You can test old and new as well.
