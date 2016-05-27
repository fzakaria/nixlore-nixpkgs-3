From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diod service: Capabilities -> CapabilityBoundingSet
Date: Fri, 27 May 2016 14:48:48 +0000
Message-ID: <15756.c222166291@nixpkgs.nixlore.dev>
In-Reply-To: <15756@nixpkgs.nixlore.dev>
References: <15756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15756#issuecomment-222166291
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a little unsure whether the syntax would be supported by `cap_from_name`, the way I read the manual, it seems like it wouldn't be, but compiling a simple test program indicates that it should work.
