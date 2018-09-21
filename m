From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: disallow special chars in machine names in network expressions
Date: Fri, 21 Sep 2018 22:02:50 +0000
Message-ID: <46806.c423683032@nixpkgs.nixlore.dev>
In-Reply-To: <46806@nixpkgs.nixlore.dev>
References: <46806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46806#issuecomment-423683032
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz fixed. I now use a more restrictive regex with `builtins.match` for this:)
