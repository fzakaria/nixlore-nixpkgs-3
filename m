From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot tests: don't use globbing
Date: Mon, 22 Jul 2019 11:27:05 +0000
Message-ID: <65259.c513752588@nixpkgs.nixlore.dev>
In-Reply-To: <65259@nixpkgs.nixlore.dev>
References: <65259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65259#issuecomment-513752588
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran all `boot` tests locally again for the second version, but just to be sure let's test two of them on ofborg too.

@GrahamcOfBorg test boot.uefiCdrom.x86_64-linux boot.uefiNetboot.x86_64-linux
