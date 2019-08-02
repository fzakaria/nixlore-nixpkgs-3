From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3ql fails to build
Date: Fri, 02 Aug 2019 23:28:06 +0000
Message-ID: <65753.c517871174@nixpkgs.nixlore.dev>
In-Reply-To: <65753@nixpkgs.nixlore.dev>
References: <65753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65753#issuecomment-517871174
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There could be a problem with the code in
* https://github.com/s3ql/s3ql/blob/7c53437e92fc5d5f2aa4eff3d8313ead40f8353b/setup.py#L221

or perhaps `cython` isn't added to `PATH`.
