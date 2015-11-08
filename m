From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitLocal uses an incorrect way to get the git directory
Date: Sun, 08 Nov 2015 02:42:31 +0000
Message-ID: <10873.c154771528@nixpkgs.nixlore.dev>
In-Reply-To: <10873@nixpkgs.nixlore.dev>
References: <10873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10873#issuecomment-154771528
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I forgot about the git inside the `$(...)$` which didn't get the `-C` flag. I'll just go back to changing directories then.
