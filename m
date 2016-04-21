From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrapy: init at 1.0.5
Date: Thu, 21 Apr 2016 22:50:33 +0000
Message-ID: <14878.c213149883@nixpkgs.nixlore.dev>
In-Reply-To: <14878@nixpkgs.nixlore.dev>
References: <14878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14878#issuecomment-213149883
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly are you doing to test this? The best approach is to configure the nix daemon to use sandboxing; this will reveal missing dependencies that would otherwise be picked up from your environment (which is probably the reason why you're not getting import errors).
