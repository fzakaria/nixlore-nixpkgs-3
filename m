From: "craigem" <craigem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: init at 0.0.1
Date: Sun, 28 Jul 2019 10:37:13 +0000
Message-ID: <65362.c515751536@nixpkgs.nixlore.dev>
In-Reply-To: <65362@nixpkgs.nixlore.dev>
References: <65362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65362#issuecomment-515751536
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A calling application would be a networking application. Additionally all the applications in that directory have no relation to this one.

I can see why that would be applicable, but this application is using modem manager to use operate a mobile phone radio to place phone calls across a mobile phone network.

Happy to switch this to "networking", just wanted to make it clear that this was not a VOIP application.
