From: "kyrias" <kyrias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inter-ui: 2.5 -> 3.0
Date: Mon, 19 Nov 2018 22:04:40 +0000
Message-ID: <50782.c440058361@nixpkgs.nixlore.dev>
In-Reply-To: <50782@nixpkgs.nixlore.dev>
References: <50782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50782#issuecomment-440058361
X-GitHub-Login: kyrias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure is expected since the postFetch puts things in the proper places, making the hash not match the zip contents.  Will be fixed by #50794.
