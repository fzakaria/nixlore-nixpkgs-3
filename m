From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Tue, 16 Feb 2016 17:49:54 +0000
Message-ID: <13042.c184797742@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-184797742
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it was test programs being compiled & run by autoconf segfaulting. The `strip: ...: File format not recognized` is not even a (fatal) error and happens always when there's shell scripts in bin/.
