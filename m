From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonApplication shouldn't add dependencies to PATH and PYTHONPATH
Date: Sun, 28 May 2017 07:46:11 +0000
Message-ID: <26146.c304498721@nixpkgs.nixlore.dev>
In-Reply-To: <26146@nixpkgs.nixlore.dev>
References: <26146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26146#issuecomment-304498721
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this because
- this is mostly about `nix-shell` where this is expected (#26151)
- we do have an issue with the wrapper including too much (#24128)
