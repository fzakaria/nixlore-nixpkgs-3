From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Tue, 17 Oct 2017 01:14:15 +0000
Message-ID: <27370.c337088253@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-337088253
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've tried with a different linker (pretty sure; I last looked into this a couple of months ago) but haven't tried the rust overlay. Is that meaningfully different in the build of rustc itself? I assumed it was a different package set but the compiler was largely the same.
