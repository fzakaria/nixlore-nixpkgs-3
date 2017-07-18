From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Tue, 18 Jul 2017 13:12:44 +0000
Message-ID: <27370.c316059242@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-316059242
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They keep their own custom version, which we support in our expression but don't use by default. I tried switching back to it but it didn't help. I'll probably iteratively get closer and closer to their build until I figure out what's causing this and file a bug :(

> On Jul 18, 2017, at 06:09, Jörg Thalheim <notifications@github.com> wrote:
>
> @copumpkin what llvm version is used by upstream rustc?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
