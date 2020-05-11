From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Mon, 11 May 2020 13:03:24 +0000
Message-ID: <41189.c626688091@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-626688091
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Not sure which exact scripts you are referring to, so I cannot really comment on that, but if you have some concrete improvements for vsliveshare on NixOS, a PR or issue at https://github.com/msteen/nixos-vsliveshare is most welcome.

> Too bad this got closed without any mention on the vscode pkg :(

You mean the vsliveshare package in nixpkgs? What do you have in mind? Some comments in the code might still be missed. Maybe a warning should be added that can be disabled by passing some flag?
