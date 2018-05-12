From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.68.1 -> 0.69.0
Date: Sat, 12 May 2018 04:09:47 +0000
Message-ID: <40375.c388528350@nixpkgs.nixlore.dev>
In-Reply-To: <40375@nixpkgs.nixlore.dev>
References: <40375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40375#issuecomment-388528350
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`colorlog` is only used by the `check_config` script. Do you need this?
`FailedToReconnectException` seems to have been introduced in https://github.com/JohnDoee/deluge-client/commit/f9163a5df0dd169d5e4ddcb22c1ffd229efc9c0d, which happened between 1.3.0 and 1.4.0, so let's just bump the package.
