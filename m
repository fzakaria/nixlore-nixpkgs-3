From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Designing a port-knocking NixOS module
Date: Fri, 31 Jul 2015 04:43:34 +0000
Message-ID: <8938.c126566178@nixpkgs.nixlore.dev>
In-Reply-To: <8938@nixpkgs.nixlore.dev>
References: <8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8938#issuecomment-126566178
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I also would like to have the option of choosing to open ports while having other open via knockknock.

I am agnostic over including a `services.knockkock.strict`, I probably would not use it, though I can see it being handy for some. It's up to you if default is `true` or `false`.
