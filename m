From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Thu, 05 Oct 2017 10:51:38 +0000
Message-ID: <30088.c334430167@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-334430167
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following test failures, when running the rust test suite:

https://gist.github.com/anonymous/95cefd8f364351b17294c59a9fe56be8

From the commandline arguments it looks, like it does something with `adb`? I think we can disable that test. The other one looks more serious.
