From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: why does /var/log/messages exist when running NixOS tests?
Date: Thu, 11 Oct 2018 23:40:24 +0000
Message-ID: <47522.c429157183@nixpkgs.nixlore.dev>
In-Reply-To: <47522@nixpkgs.nixlore.dev>
References: <47522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47522#issuecomment-429157183
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked under /tmp and saw /tmp/vm-state-machine. I notice many tests use machine as the name. And yes I notice this when interactively running the test vm.

Thank you very much for explaining!
