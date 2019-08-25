From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix firefox 60
Date: Sun, 25 Aug 2019 11:42:15 +0000
Message-ID: <67426.c524623336@nixpkgs.nixlore.dev>
In-Reply-To: <67426@nixpkgs.nixlore.dev>
References: <67426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67426#issuecomment-524623336
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Untested) Alternatively, the flag `--cap-lints warn` could probably be passed to rustc (with the RUSTFLAGS environment variable for example).
