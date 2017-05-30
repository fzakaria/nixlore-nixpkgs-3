From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave broken on darwin
Date: Tue, 30 May 2017 10:36:07 +0000
Message-ID: <21687.c304839762@nixpkgs.nixlore.dev>
In-Reply-To: <21687@nixpkgs.nixlore.dev>
References: <21687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21687#issuecomment-304839762
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me
`nix-shell -p octave --run "octave <(echo 'disp(ones(10,10))')"`
works on darwin. I think this can be closed.
