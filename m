From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 19 Feb 2015 20:57:59 +0000
Message-ID: <6447.c75134504@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-75134504
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! What would a proper invocation of `readlink` look like? cc @gridaphobe

This is handy to do as it lets you configure in one environment, and kick off a build from another. Perhaps such things are doomed, but it certainly makes nixpkgs adoption easier when it works.
