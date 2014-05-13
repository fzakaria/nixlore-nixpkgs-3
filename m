From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Posterazor: add
Date: Tue, 13 May 2014 10:40:11 +0000
Message-ID: <2538.c42940134@nixpkgs.nixlore.dev>
In-Reply-To: <2538@nixpkgs.nixlore.dev>
References: <2538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2538#issuecomment-42940134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It no longer downloads. Adding a stable mirror would be best, but it might not exist.
- Is using older gcc necessary?
- Yes, `meta.platforms` should contain the platforms that make sense for the package, and it determines what http://hydra.nixos.org builds (unless overridden by `hydraPlatforms`).
- Use lowercase name, see http://nixos.org/nixpkgs/manual/#idm140333184443184 ("package naming"). I see Debian and Fedora do use "posterazor" as well.
