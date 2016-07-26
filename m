From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incompatible services.phpfpm change
Date: Tue, 26 Jul 2016 21:03:10 +0000
Message-ID: <17253.c235404619@nixpkgs.nixlore.dev>
In-Reply-To: <17253@nixpkgs.nixlore.dev>
References: <17253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17253#issuecomment-235404619
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, breaking has happened before and will happen in the future. I just want to minimize them.

I've opened a PR to revert the phpfpm interface change: https://github.com/NixOS/nixpkgs/pull/17285
