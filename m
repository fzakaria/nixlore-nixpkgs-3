From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep: init at 0.3.1
Date: Thu, 05 Oct 2017 06:52:11 +0000
Message-ID: <30108.c334375024@nixpkgs.nixlore.dev>
In-Reply-To: <30108@nixpkgs.nixlore.dev>
References: <30108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30108#issuecomment-334375024
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should compile it from source. It doesn't even have any dependencies, which makes it trivial to write the expression by hand, without `go2nix`
