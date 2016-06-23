From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc, gcc: closure-size fixes for ARM targets
Date: Thu, 23 Jun 2016 19:54:54 +0000
Message-ID: <15867.c228164736@nixpkgs.nixlore.dev>
In-Reply-To: <15867@nixpkgs.nixlore.dev>
References: <15867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15867#issuecomment-228164736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem there is that `allow*` doesn't play well with multiple outputs, as typically some of the outputs do have a large closure and you can't specify these per-output.
