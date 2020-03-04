From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Wed, 04 Mar 2020 03:54:42 +0000
Message-ID: <81327.c594312652@nixpkgs.nixlore.dev>
In-Reply-To: <81327@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#issuecomment-594312652
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli What's the rationale for hardcoding tty1 here? I was under the impression we could leave the name as `cage@` and allow users to set whichever tty they wanted.
