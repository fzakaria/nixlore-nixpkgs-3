From: "gtgteq" <gtgteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailcatcher: Could not find daemons-1.3.1 in any of the sources (Bundler::GemNotFound)
Date: Sat, 23 Jan 2021 00:46:26 +0000
Message-ID: <85989.c765802429@nixpkgs.nixlore.dev>
In-Reply-To: <85989@nixpkgs.nixlore.dev>
References: <85989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85989#issuecomment-765802429
X-GitHub-Login: gtgteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `BUNDLE_PATH` in `~/.bundle/config` then both programs run fine.
