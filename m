From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl privilages lost on update to 17.03.1437.a2c7482319
Date: Wed, 07 Feb 2018 13:25:23 +0000
Message-ID: <27254.c363767689@nixpkgs.nixlore.dev>
In-Reply-To: <27254@nixpkgs.nixlore.dev>
References: <27254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27254#issuecomment-363767689
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for leaving this issue open for so long - I discovered the actual culprit *was* a change I had made in my configuration file (but the effects of the change were different depending on whether you had rebooted, which was why I was confused).

I'll open a seperate issue describing that, and close this one
