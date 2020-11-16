From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: determinism of the interpreters and bytecode (pyc) files
Date: Mon, 16 Nov 2020 11:41:41 +0000
Message-ID: <22570.c727926459@nixpkgs.nixlore.dev>
In-Reply-To: <22570@nixpkgs.nixlore.dev>
References: <22570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22570#issuecomment-727926459
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages are mostly reproducible again on master. An exception is pytest, which generates its own bytecode. The interpreters are not yet.
