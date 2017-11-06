From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include Tensorflow C++ Artifacts
Date: Mon, 06 Nov 2017 09:53:28 +0000
Message-ID: <31046.c342098522@nixpkgs.nixlore.dev>
In-Reply-To: <31046@nixpkgs.nixlore.dev>
References: <31046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31046#issuecomment-342098522
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai detecting that during the compilation is impure, we specifically don't want that.

I'll check out your problems with CUDA version; it's strange because it worked for me and we made no serious changes since.
