From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kodi v18 with InputStream Adaptive
Date: Sun, 21 Apr 2019 10:32:54 +0000
Message-ID: <49445.c485241426@nixpkgs.nixlore.dev>
In-Reply-To: <49445@nixpkgs.nixlore.dev>
References: <49445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49445#issuecomment-485241426
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpages I thought I had read somewhere it was a dependency of inputstream-adaptive itself, not kodi... but I can't find a reference to that now (and you aren't having this issue) so that's obviously wrong.
If this python library is a dependency and assumes the system already has it installed I guess the two options are to include with kodi itself, or make a nix package for netflix.
