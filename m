From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.3.8 -> 1.3.9
Date: Thu, 06 Dec 2018 13:43:32 +0000
Message-ID: <51610.c444874662@nixpkgs.nixlore.dev>
In-Reply-To: <51610@nixpkgs.nixlore.dev>
References: <51610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51610#issuecomment-444874662
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `mkOverride`, the only thing I'm worried about is the possible increase in evaluation time due to `lib.composeExtensions`. But noone seems to have complained yet :)
