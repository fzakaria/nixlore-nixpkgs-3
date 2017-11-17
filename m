From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing __sincos header on macOS
Date: Fri, 17 Nov 2017 03:44:47 +0000
Message-ID: <31725.c345137419@nixpkgs.nixlore.dev>
In-Reply-To: <31725@nixpkgs.nixlore.dev>
References: <31725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31725#issuecomment-345137419
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah okay. We could either do a re-export trick like we already do with libc/libkernel or just amend the headers. It would probably make sense in the longer run to do a re-export trick regardless to get some consistency across OS releases, but hard to say if it's worth it.
