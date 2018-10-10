From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase Virtualbox disk image size
Date: Wed, 10 Oct 2018 09:56:53 +0000
Message-ID: <46649.c428512022@nixpkgs.nixlore.dev>
In-Reply-To: <46649@nixpkgs.nixlore.dev>
References: <46649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46649#issuecomment-428512022
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I missed the ongoing discussion here before filing #48149 

It looks like 100GB is indeed untenable with the default timeouts. We can try some changes to the timeouts and a slightly smaller size, but it looks like the increase in time is _not_ linear with the size increase, but way worse.
