From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl privilages lost on update to 17.03.1437.a2c7482319
Date: Sun, 16 Jul 2017 13:51:21 +0000
Message-ID: <27254.c315610438@nixpkgs.nixlore.dev>
In-Reply-To: <27254@nixpkgs.nixlore.dev>
References: <27254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27254#issuecomment-315610438
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release you updated to is a2c7482319cb5384f518f318c2ecd5d64adba7d0 which was created on June 28th. The latest NixOS 17.03 release is 849b5a5193be4c3e61af53e8db5bdb9d95b2074f from July 13th. Have you tried this release?

The Git commit range you specified does contain changes to systemd, but from looking at it I could not tell which one is the culprit. Fingers crossed that it has already been fixed :)
