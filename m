From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix trackpoint configuration on some systems
Date: Fri, 25 Jul 2014 14:04:20 +0000
Message-ID: <3370.c50153364@nixpkgs.nixlore.dev>
In-Reply-To: <3370@nixpkgs.nixlore.dev>
References: <3370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3370#issuecomment-50153364
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not merge. We have to find another solution because this one (even before my changes) doesn't work correctly. The settings are not applied after system start because the commands are executed before `/sys/devices/...` is availble

I'll search for other solutions
