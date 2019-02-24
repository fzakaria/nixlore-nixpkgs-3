From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Sun, 24 Feb 2019 22:05:07 +0000
Message-ID: <55945.c466822203@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-466822203
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just tried the same command on another machine with a different `configuration.nix`, and there was a similar failure.  I was ready to close this issue (as long as the behaviour is consistent, this issue is invalid), but then i tried it second time to capture the output, and it built fine...
