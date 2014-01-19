From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: fixed build for i686 and maybe darwin
Date: Sun, 19 Jan 2014 21:21:25 +0000
Message-ID: <1550.c32720281@nixpkgs.nixlore.dev>
In-Reply-To: <1550@nixpkgs.nixlore.dev>
References: <1550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1550#issuecomment-32720281
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that patchelf won't work on Darwin, but since we use an impure build on Darwin you can probably just disable that there
