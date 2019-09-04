From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option fails if configuration has trace output
Date: Wed, 04 Sep 2019 17:52:39 +0000
Message-ID: <67659.c528012108@nixpkgs.nixlore.dev>
In-Reply-To: <67659@nixpkgs.nixlore.dev>
References: <67659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67659#issuecomment-528012108
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC traces go to `stderr`, while the actual output goes to `stdout`. As I hacked around in `nixos-option` as well, I can probably take a look at this during the next days...
