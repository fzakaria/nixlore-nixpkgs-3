From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use Stack and libsodium
Date: Tue, 16 Apr 2019 15:57:46 +0000
Message-ID: <59374.c483723200@nixpkgs.nixlore.dev>
In-Reply-To: <59374@nixpkgs.nixlore.dev>
References: <59374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59374#issuecomment-483723200
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry- the lib-dirs directory doesn’t have the right libs. If you look in the directory there id no .a or .so files. You need libsodium.out for this case.
