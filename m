From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 68: sqlite-3.26.0: 1 advisory
Date: Sun, 23 Jun 2019 13:53:17 +0000
Message-ID: <61960.c504754526@nixpkgs.nixlore.dev>
In-Reply-To: <61960@nixpkgs.nixlore.dev>
References: <61960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61960#issuecomment-504754526
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't just apply debian patches, I'm afraid.  Apparently we use some "minified" version where almost all code is in a single file (> 200k lines), whereas they use a version with individual reasonably sized files.
