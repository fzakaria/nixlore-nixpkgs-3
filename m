From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitolite-shell: No such file or directory
Date: Fri, 29 May 2015 11:51:23 +0000
Message-ID: <8020.c106781990@nixpkgs.nixlore.dev>
In-Reply-To: <8020@nixpkgs.nixlore.dev>
References: <8020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8020#issuecomment-106781990
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could try running "gitolite setup" as gitolite user in the gitolite datadir. Better backup your datadir beforehand but the procedure should be non destructive.
