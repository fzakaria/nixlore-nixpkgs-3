From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zap fails to start
Date: Wed, 06 May 2020 15:06:47 +0000
Message-ID: <87106.c624705480@nixpkgs.nixlore.dev>
In-Reply-To: <87106@nixpkgs.nixlore.dev>
References: <87106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87106#issuecomment-624705480
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a try to bump Zap to 2.9.0, but they transitioned their build system from `ant` to `gradle` since the latest version present in `nixpkgs`.
Not too familiar with that, I gave it a try anyway, using `gradle2nix`, but tadfisher/gradle2nix#12 killed my progress...
