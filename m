From: "samrose" <samrose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigbluebutton: init at 2.2.2
Date: Thu, 09 Apr 2020 10:58:14 +0000
Message-ID: <83072.c611466451@nixpkgs.nixlore.dev>
In-Reply-To: <83072@nixpkgs.nixlore.dev>
References: <83072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83072#issuecomment-611466451
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fails to build, as gradle tries to download things from the internet:


Elsewhere I found work on `gradle2nix`
https://github.com/NixOS/nixpkgs/issues/17342
https://github.com/NixOS/nixpkgs/pull/77422
https://github.com/tadfisher/gradle2nix

So noting that here for reference
