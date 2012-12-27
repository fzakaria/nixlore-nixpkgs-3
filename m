From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set CONFIG_SHELL to stdenv.shell in default builder
Date: Thu, 27 Dec 2012 14:34:08 +0000
Message-ID: <233.c11708970@nixpkgs.nixlore.dev>
In-Reply-To: <233@nixpkgs.nixlore.dev>
References: <233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233#issuecomment-11708970
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using /bin/bash, if it exists and runs, should not be any problem.

On the other hand, such variable could be set in the preHook of stdenvLinux.
