From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: common-updater-scripts: incorrect handling of latest nix's hash mismatch messages
Date: Fri, 01 Feb 2019 07:42:27 +0000
Message-ID: <54962.c459634721@nixpkgs.nixlore.dev>
In-Reply-To: <54962@nixpkgs.nixlore.dev>
References: <54962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54962#issuecomment-459634721
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about adding a flag to nix, which turns on machine readable error messages with a guaranty that those messages will not change in a backward incompatible way?
Would need someone to add that.
But wouldn't that be better to parse error messages intended for human readers with shell tools?
