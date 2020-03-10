From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run nix-shell
Date: Tue, 10 Mar 2020 17:48:35 +0000
Message-ID: <82149.c597224120@nixpkgs.nixlore.dev>
In-Reply-To: <82149@nixpkgs.nixlore.dev>
References: <82149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82149#issuecomment-597224120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have anything in your .bashrc which might be relevant? it looks like something non-standard is happening.

Also, you can try `set +h` to force the shell to always look up the path for a command name
