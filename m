From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fs-s3fs: init at 1.0.0
Date: Mon, 26 Nov 2018 02:02:14 +0000
Message-ID: <50471.c441497371@nixpkgs.nixlore.dev>
In-Reply-To: <50471@nixpkgs.nixlore.dev>
References: <50471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50471#issuecomment-441497371
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to skip the tests in `pyftpdlib` for now. I'm not that surprised that an FTP library has a certain set of impure tests (that behave differently in Hydra builds and Borg tests, locally the simply worked).
