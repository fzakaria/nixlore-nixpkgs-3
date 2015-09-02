From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Eclipse executable launcher was unable to locate its companion shared library
Date: Wed, 02 Sep 2015 10:29:05 +0000
Message-ID: <9587.c137018149@nixpkgs.nixlore.dev>
In-Reply-To: <9587@nixpkgs.nixlore.dev>
References: <9587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9587#issuecomment-137018149
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specifically, it's the `-a "$0"` flag to exec that is the problem.
