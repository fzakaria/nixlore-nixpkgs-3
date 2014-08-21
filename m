From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cool-old-term: add 0.9
Date: Thu, 21 Aug 2014 15:34:17 +0000
Message-ID: <3685.c52937362@nixpkgs.nixlore.dev>
In-Reply-To: <3685@nixpkgs.nixlore.dev>
References: <3685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3685#issuecomment-52937362
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to squash your commits together and force update your feature branch.

Also, I think that you should remove the packaging directory and try to:
- mv 'imports' & 'konsole-qml-plugin' into $out/( lib || libexec ), since these contain binaries
- mv 'app/*' into $out/share, since this doesn't
