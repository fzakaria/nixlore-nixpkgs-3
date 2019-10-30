From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutls-kdh-1.0.drv doesn't build
Date: Wed, 30 Oct 2019 02:49:53 +0000
Message-ID: <72123.c547715994@nixpkgs.nixlore.dev>
In-Reply-To: <72123@nixpkgs.nixlore.dev>
References: <72123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72123#issuecomment-547715994
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to follow up, gnutls-kdh doesn't build with nettle-3.5.1. Seeing as the repo is quite inactive, either we get rid of it, or freeze nettle. 

I'm personally in favor of getting rid of it
