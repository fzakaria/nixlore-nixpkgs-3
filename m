From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Tue, 04 Dec 2018 19:54:38 +0000
Message-ID: <45306.c444235348@nixpkgs.nixlore.dev>
In-Reply-To: <45306@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#issuecomment-444235348
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things I would like to see from this:
- Use `toINI`
- Move whichever bits of configuration we can to the right modules. Just because upstream doesn't have a drop-in mechanism and so has to hardcode things doesn't mean that we have to.
