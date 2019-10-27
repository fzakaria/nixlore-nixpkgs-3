From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sun, 27 Oct 2019 00:39:42 +0000
Message-ID: <72038.c546651518@nixpkgs.nixlore.dev>
In-Reply-To: <72038@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#issuecomment-546651518
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like there's failure on aarch, may want to put platforms to "x86_64_linux", don't want hydra to constantly try to rebuild an unsupported package
