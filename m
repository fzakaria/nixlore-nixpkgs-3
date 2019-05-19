From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: re-init at 3.6.1
Date: Sun, 19 May 2019 10:47:35 +0000
Message-ID: <61702.c493746352@nixpkgs.nixlore.dev>
In-Reply-To: <61702@nixpkgs.nixlore.dev>
References: <61702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61702#issuecomment-493746352
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: I tried to build it using a derivation that fetches the sources with `outputHashMode = "recursive";`.
This however fails because the output of the fetcher is not reproducible.

You can find my failed attempt here:
https://github.com/mguentner/nixpkgs/commit/c2f6a7d861a7e463e4f0fa5ede87381a3e147b0a
