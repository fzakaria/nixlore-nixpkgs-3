From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Wed, 27 Dec 2017 23:16:05 +0000
Message-ID: <33106.c354194393@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354194393
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace of the process https://gist.github.com/pbogdan/4d7d5b450b2d14aed6f382fb17caaf27 - in particular https://gist.github.com/pbogdan/4d7d5b450b2d14aed6f382fb17caaf27#file-steam-trace-L425
