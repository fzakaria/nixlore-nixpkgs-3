From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Wed, 03 Aug 2016 14:43:40 +0000
Message-ID: <17460.c237257304@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237257304
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `chrome://sandbox` to see which sandboxing measures are in effect. It's probably useful to compare those for the `disable-setuid-sandbox` case and vanilla Nixpkgs chromium. If they're the same, I think a wrapper is a viable alternative (you'll get an annoying error, though ...)
