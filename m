From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: building java targets fails because bazel downloads ijar binary
Date: Wed, 19 Jun 2019 16:44:08 +0000
Message-ID: <63096.c503639450@nixpkgs.nixlore.dev>
In-Reply-To: <63096@nixpkgs.nixlore.dev>
References: <63096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63096#issuecomment-503639450
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress: I've built a local package with fixed `ijar` and I'm using `--override_repository` to point to that package. This setting is done inside a system-wide bazelrc file.

Hopefully I'll be able to open a PR today.
