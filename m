From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pybind11 not installed correctly
Date: Sun, 06 Jan 2019 13:27:02 +0000
Message-ID: <53497.c451741615@nixpkgs.nixlore.dev>
In-Reply-To: <53497@nixpkgs.nixlore.dev>
References: <53497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53497#issuecomment-451741615
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it is caused by the upstream commit "Stop including pybind11 as a submodule" ( inducer/pyopencl@6fe7f4a6fe56819c66155c1764ed6367d5a286e7 ), and a fix on the nix side is to add `pybind11` as a dependency to `pyopencl` package.
