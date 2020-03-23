From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nixpkgs/lib/strings: add stringToValidNixPath
Date: Mon, 23 Mar 2020 19:40:31 +0000
Message-ID: <83223.c602814921@nixpkgs.nixlore.dev>
In-Reply-To: <83223@nixpkgs.nixlore.dev>
References: <83223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83223#issuecomment-602814921
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm obviously biased towards my solution :). Some arguments for my solution are that it uses regex-based replacement, which should be faster than `builtins.replaceStrings` and the code is very clear as to what it does.
