From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable language-puppet again
Date: Fri, 20 Apr 2018 20:45:10 +0000
Message-ID: <39248.c383217436@nixpkgs.nixlore.dev>
In-Reply-To: <39248@nixpkgs.nixlore.dev>
References: <39248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39248#issuecomment-383217436
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I have removed  `x86_64-darwin` support. 
The failure seems to be related to a deps. It was working on OS X back when I have had a chance to test it on that platform. I don't bother much about it really.
