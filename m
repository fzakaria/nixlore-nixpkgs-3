From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goimapnotify: init at 2.0
Date: Thu, 16 Apr 2020 16:58:53 +0000
Message-ID: <83385.r394826953@nixpkgs.nixlore.dev>
In-Reply-To: <83385@nixpkgs.nixlore.dev>
References: <83385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83385#pullrequestreview-394826953
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@wohanley I've managed to make it work after changing some variables in my config, at least for `-list`. I wouldn't say this project has the best UX regarding error handling. It also printed my boxes in a somewhat malformed format, but I guess that shouldn't hold it from getting into our package collection if you'd be willing to maintain it.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
