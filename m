From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pulumi Update 1.12.0 > 2.2.1
Date: Sun, 07 Jun 2020 10:47:04 +0000
Message-ID: <88013.c640196248@nixpkgs.nixlore.dev>
In-Reply-To: <88013@nixpkgs.nixlore.dev>
References: <88013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88013#issuecomment-640196248
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mudrii some solution similar to terraform makes sense to me
@MarcoPolo pulumi downloads the plugins automatically, but they don't work in nix unless you patch them, see the comment in my PR #72373
