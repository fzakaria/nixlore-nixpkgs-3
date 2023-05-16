From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Tue, 16 May 2023 11:28:37 +0000
Message-ID: <61580.c1549483441@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-1549483441
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `postgresql.lib` output also doesn't include pkg-config definitions which can screw up builds from non-sandboxed environments like the devshell.
