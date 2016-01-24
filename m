From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Sun, 24 Jan 2016 05:25:00 +0000
Message-ID: <11798.c174254987@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-174254987
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last commit seems to get Linux up and running.

The trick there is that, as far as I can see, Linux was working because the grep executable came along with the bootstrap tools. Explicitly requiring `gnugrep` required a bit more plumbing.

Any help getting other stdenvs in order would be much appreciated!
