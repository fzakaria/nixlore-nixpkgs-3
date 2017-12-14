From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.93 -> 2.94
Date: Thu, 14 Dec 2017 21:35:08 +0000
Message-ID: <32601.c351842802@nixpkgs.nixlore.dev>
In-Reply-To: <32601@nixpkgs.nixlore.dev>
References: <32601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32601#issuecomment-351842802
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it would be better if nixpkgs tracked Jenkins LTS releases. Currently we're tracking the weekly releases in both NixOS master and release-17.09, and it feels like a bit too much (IMHO). LTS releases get major updates every 12 weeks, followed by bug and security fixes.

https://jenkins.io/download/

Thoughs?
