From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration dies on line 326
Date: Wed, 07 Oct 2015 10:03:26 +0000
Message-ID: <10261.c146138324@nixpkgs.nixlore.dev>
In-Reply-To: <10261@nixpkgs.nixlore.dev>
References: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261#issuecomment-146138324
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've seen this as well once or twice. It's mysterious since I can't imagine why reading `/proc/1/exe` would fail.
