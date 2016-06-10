From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-gaps: init at 4.12
Date: Fri, 10 Jun 2016 16:33:09 +0000
Message-ID: <15917.c225231680@nixpkgs.nixlore.dev>
In-Reply-To: <15917@nixpkgs.nixlore.dev>
References: <15917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15917#issuecomment-225231680
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fmthoma, sorry to keep making you jump through hoops, but in `i3-gaps.nix` rather than copy-pasting `default.nix`, would you mind invoking `callPackage` and only override those fields that are changing?
