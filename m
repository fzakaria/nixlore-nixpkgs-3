From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use Racket's OpenGL FFI
Date: Thu, 31 Jan 2019 16:36:10 +0000
Message-ID: <52990.c459412624@nixpkgs.nixlore.dev>
In-Reply-To: <52990@nixpkgs.nixlore.dev>
References: <52990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52990#issuecomment-459412624
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does adding `libGLU`'s `.../lib` to the `LD_LIBRARY_PATH` environment variable help?
