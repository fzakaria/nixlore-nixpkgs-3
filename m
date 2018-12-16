From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 11.5.1 -> 11.5.4
Date: Sun, 16 Dec 2018 15:45:49 +0000
Message-ID: <52386.c447653134@nixpkgs.nixlore.dev>
In-Reply-To: <52386@nixpkgs.nixlore.dev>
References: <52386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52386#issuecomment-447653134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin @GrahamcOfBorg vm tests still seem to be broken - ran them locally - went through.

Noticed a 

> gitlab# Both Deployment and its :status machine have defined a different default for "status". Use only one or the other for defining defaults to avoid unexpected behaviors.

warning, not sure if this was there before already or not.
