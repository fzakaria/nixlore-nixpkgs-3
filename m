From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel panic on AWS nano
Date: Wed, 18 Apr 2018 11:22:34 +0000
Message-ID: <39078.c382353794@nixpkgs.nixlore.dev>
In-Reply-To: <39078@nixpkgs.nixlore.dev>
References: <39078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39078#issuecomment-382353794
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think it's a counting semaphore bug in netfilter which doesn't cope with high-concurrency scenarios.
