From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add htop for OSX
Date: Mon, 19 May 2014 04:39:52 +0000
Message-ID: <2690.c43465603@nixpkgs.nixlore.dev>
In-Reply-To: <2690@nixpkgs.nixlore.dev>
References: <2690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2690#issuecomment-43465603
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we perhaps rename the existing `htop` attr to `htop_linux`, and make a new `htop` attr that is conditioned on the current platform?
