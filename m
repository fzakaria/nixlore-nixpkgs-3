From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too slow downloads from cache
Date: Thu, 09 Jul 2015 10:27:40 +0000
Message-ID: <8502.c119901625@nixpkgs.nixlore.dev>
In-Reply-To: <8502@nixpkgs.nixlore.dev>
References: <8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8502#issuecomment-119901625
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying the partial solution of getting our local DNS to return always the same cloudfront IP: 54.230.219.42. This one is not very fast (~1MB/s), but seems reliable. It does not get stuck like most returned by the DNS.
