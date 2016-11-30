From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell jni package needs cpphs on MacOS
Date: Wed, 30 Nov 2016 00:52:46 +0000
Message-ID: <20800.c263749510@nixpkgs.nixlore.dev>
In-Reply-To: <20800@nixpkgs.nixlore.dev>
References: <20800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20800#issuecomment-263749510
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the issue that the clang preprocessor (which we use on Darwin but not on Linux) doesn't work well for it? It shouldn't otherwise care about platform.
