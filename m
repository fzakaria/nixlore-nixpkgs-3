From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Sat, 24 Nov 2018 10:12:54 +0000
Message-ID: <50959.c441357037@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441357037
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't it be possible to patch `matplotlib` to set those environment variables itself on import? Not sure if there is some code that always runs on import though, does python always run the top-level python file even if I do `from matplotlib import y`?

@fusion809 It *will* be removed. See https://groups.google.com/forum/#!topic/sage-devel/UgVUEFwL_D4 for details.
