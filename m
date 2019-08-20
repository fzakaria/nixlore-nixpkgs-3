From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.10.1 -> 0.12.0
Date: Tue, 20 Aug 2019 00:05:16 +0000
Message-ID: <66947.c522799688@nixpkgs.nixlore.dev>
In-Reply-To: <66947@nixpkgs.nixlore.dev>
References: <66947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66947#issuecomment-522799688
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test using `/etc` that I was referring to is `test directory::directory_in_root`. Not `directory::home_directory`.

If you want to list all the directory while in the sandbox you can build starship on the `starship-list-dirs` branch of my fork http://github.com/bbigras/nixpkgs. I added the read_dir() stuff in a new unit test.
