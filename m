From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chrome segfault
Date: Wed, 09 Mar 2016 21:16:11 +0000
Message-ID: <13782.c194509829@nixpkgs.nixlore.dev>
In-Reply-To: <13782@nixpkgs.nixlore.dev>
References: <13782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13782#issuecomment-194509829
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I already checked that, sse2 appears in the ouput (Ivy Bridge hardware, so yea..)

But unless I'm missing something, it doesn't actually appear in any of the output you list. There's ssse3, sse4_1, and sse4_2, but no sse2. If it's blindly checking for sse2, that could confuse it.
