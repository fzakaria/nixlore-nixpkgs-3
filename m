From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.googletrans: init at 2.4.0
Date: Thu, 20 Feb 2020 09:08:50 +0000
Message-ID: <80430.c588812606@nixpkgs.nixlore.dev>
In-Reply-To: <80430@nixpkgs.nixlore.dev>
References: <80430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80430#issuecomment-588812606
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum... now tests run but I can see these becoming flaky if too many builds are triggered and `translate.google.com` stops responding or throttles retries.

Also, all green but both builds report failure. I'm a bit confused.

I feel tempted to disable tests and add a comment about this. Advice?
