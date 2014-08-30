From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxhexeditor: adding version 0.22
Date: Sat, 30 Aug 2014 07:02:20 +0000
Message-ID: <3719.c53950953@nixpkgs.nixlore.dev>
In-Reply-To: <3719@nixpkgs.nixlore.dev>
References: <3719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3719#issuecomment-53950953
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, removed my manually created symbolic link /bin/bash and could reproduce the error. Fixed shebang. The package should now build. Sorry for that mistake.
