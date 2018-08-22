From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] imagemagick: disable ghostscript vector formats
Date: Wed, 22 Aug 2018 10:18:02 +0000
Message-ID: <45457.c414984522@nixpkgs.nixlore.dev>
In-Reply-To: <45457@nixpkgs.nixlore.dev>
References: <45457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45457#issuecomment-414984522
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are such settings overridable in the runtime in case of trusted Postscript file source (as in: verified MetaPost script) or reasonable isolation measures (as in: container-like isolation with no network access and no write access outside tmpfs)?
