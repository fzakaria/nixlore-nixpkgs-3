From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seafile-shared-6.2.4 fails to build: http-tx-mgr.c:1115:5: error: duplicate case value
Date: Thu, 29 Nov 2018 23:20:40 +0000
Message-ID: <51238.c443030923@nixpkgs.nixlore.dev>
In-Reply-To: <51238@nixpkgs.nixlore.dev>
References: <51238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51238#issuecomment-443030923
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda after backporting, seafile-shared-6.2.7 at least builds. I wasn't able to test the corresponding seafile-client so far though, as building from the git branch makes me built Qt from source – and this still takes its time.

I nevertheless will prepare a PR for this.
