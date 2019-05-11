From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Sat, 11 May 2019 14:01:18 +0000
Message-ID: <1000.c491513497@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-491513497
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also does not work  when installing with `nix-env -i` and setting config as documented above.


edit : `aspellWithDicts` works as expected, but requires `aspell` to be compiled from source every time you want to add a language, which is not ideal!
