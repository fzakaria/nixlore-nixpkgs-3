From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer
Date: Sun, 08 Jul 2018 16:10:20 +0000
Message-ID: <43027.c403298146@nixpkgs.nixlore.dev>
In-Reply-To: <43027@nixpkgs.nixlore.dev>
References: <43027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43027#issuecomment-403298146
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't post screenshots of terminals - copy/paste the text instead. The ```teamviewerd.service``` error is because you didn't activate it via ```config.services.teamviewer.enable = true;```. 

Would any of you be interested in taking a shot at a PR that updates teamviewer?
