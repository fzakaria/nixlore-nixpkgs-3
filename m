From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prosody service
Date: Thu, 04 Sep 2014 11:03:57 +0000
Message-ID: <3960.c54453343@nixpkgs.nixlore.dev>
In-Reply-To: <3960@nixpkgs.nixlore.dev>
References: <3960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3960#issuecomment-54453343
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, https://github.com/NixOS/nixpkgs/blob/785eaf2cea3c57daef96bb209f44589e3f48a7ff/lib/options.nix#L23 says that the `option` argument to `mkOption` is deprecated but I haven't figured out what to replace it with yet :) looks like you're using old idioms.
