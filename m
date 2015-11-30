From: "TimoMeijer" <TimoMeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm module: Extract greeter configuration and add theme options
Date: Mon, 30 Nov 2015 13:06:56 +0000
Message-ID: <11336.c160622641@nixpkgs.nixlore.dev>
In-Reply-To: <11336@nixpkgs.nixlore.dev>
References: <11336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11336#issuecomment-160622641
X-GitHub-Login: TimoMeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles I have pushed a final version after getting some help from @lethalman. It improves the greeter option and should fix the issues with multiple greeters. The current behaviour is:
- A user can enable another greeter(When they get added)
- A user can override the greeter options to set a custom greeter
- When multiple greeters are enabled, it should error
