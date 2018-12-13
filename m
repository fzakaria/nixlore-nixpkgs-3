From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.manhole: init at 1.5.0
Date: Thu, 13 Dec 2018 09:04:29 +0000
Message-ID: <51929.c446892907@nixpkgs.nixlore.dev>
In-Reply-To: <51929@nixpkgs.nixlore.dev>
References: <51929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51929#issuecomment-446892907
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

I can't reproduce the `/tmp/manhole-socket` removal failure on my macOS 10.13 machine, but it looks like I need to disable the tests anyway: another test fails, suggesting upstream doesn't run them on macOS.

Updated with tests disabled on Darwin.
