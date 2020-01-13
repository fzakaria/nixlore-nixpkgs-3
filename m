From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Mon, 13 Jan 2020 15:14:25 +0000
Message-ID: <77578.r341912997@nixpkgs.nixlore.dev>
In-Reply-To: <77578@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#pullrequestreview-341912997
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A couple notes as I work through this...

Some issues with `webroot` at the moment. The `tmpfiles` rules reference `webroot` but for DNS certs this won't be defined.
