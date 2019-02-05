From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSSD's depedency on NSCD should be optional or maybe removed
Date: Tue, 05 Feb 2019 16:26:49 +0000
Message-ID: <39733.c460703975@nixpkgs.nixlore.dev>
In-Reply-To: <39733@nixpkgs.nixlore.dev>
References: <39733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39733#issuecomment-460703975
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not really trivial to solve - one approach might be the one descibed in https://github.com/NixOS/nixpkgs/issues/55276, which would allow us to make nscd optional again.
