From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow spaces in variables set through makeWrapperArgs
Date: Tue, 19 Apr 2016 06:44:11 +0000
Message-ID: <14753.c211758494@nixpkgs.nixlore.dev>
In-Reply-To: <14753@nixpkgs.nixlore.dev>
References: <14753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14753#issuecomment-211758494
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how do we proceed with this? Is anyone able to test the fix on Darwin?

Edit: I tested the bash string splitting on a Mac (without Nix) which worked fine.
