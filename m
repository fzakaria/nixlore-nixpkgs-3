From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Tue, 23 Jun 2020 00:44:54 +0000
Message-ID: <65303.c647840293@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303#issuecomment-647840293
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the status here? If I understood correctly, the usage in cbindgen is resolved following #70259, but 10 other packages still use `RUSTC_BOOTSTRAP`.
