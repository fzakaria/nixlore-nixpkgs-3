From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03-beta tag isn't picked up by git describe
Date: Tue, 08 Mar 2016 06:38:46 +0000
Message-ID: <13737.c193627602@nixpkgs.nixlore.dev>
In-Reply-To: <13737@nixpkgs.nixlore.dev>
References: <13737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13737#issuecomment-193627602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, well, this case doesn't seem so bad as re-tagging releases. The main "danger" is that different people will get different `git describe` behavior due to one of them not force-updating it. I forgot to /cc @domenkozar.
