From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox not fit for use
Date: Sat, 11 Oct 2014 20:20:37 +0000
Message-ID: <4474.c58763174@nixpkgs.nixlore.dev>
In-Reply-To: <4474@nixpkgs.nixlore.dev>
References: <4474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4474#issuecomment-58763174
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the references don't seem serious; I inspected some and they were all just `__FILE__` location encoded in error messages. Nevertheless, it's a source of non-determinism (off-topic in this issue anyway).
