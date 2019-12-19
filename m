From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfuzz: init at 2.4.2
Date: Thu, 19 Dec 2019 21:00:54 +0000
Message-ID: <76058.c567675008@nixpkgs.nixlore.dev>
In-Reply-To: <76058@nixpkgs.nixlore.dev>
References: <76058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76058#issuecomment-567675008
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to have it your original way, you would need to override the interpreter for each python module, similiar to https://github.com/NixOS/nixpkgs/blob/1c15955340811db41e8d37da18254c7510a07ea2/pkgs/top-level/python-packages.nix#L254
