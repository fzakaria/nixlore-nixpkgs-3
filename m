From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git commands fail on OS X due to Apple's custom SSH config options
Date: Thu, 26 May 2016 21:15:43 +0000
Message-ID: <15686.c221997029@nixpkgs.nixlore.dev>
In-Reply-To: <15686@nixpkgs.nixlore.dev>
References: <15686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15686#issuecomment-221997029
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably wouldn't be too bad to compile the OSX version of OpenSSH:
http://opensource.apple.com/source/OpenSSH/OpenSSH-195.10.2/

I think we'd prefer to not have to use the builtin system library for purity reasons.
