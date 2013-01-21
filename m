From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to gcc 4.7
Date: Mon, 21 Jan 2013 10:35:17 +0000
Message-ID: <237.c12492213@nixpkgs.nixlore.dev>
In-Reply-To: <237@nixpkgs.nixlore.dev>
References: <237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237#issuecomment-12492213
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jan 21, 2013 at 02:26:18AM -0800, Vladimír Čunát wrote:

> I also wondered about that. Certainly they should be merged before merging either into master.

The main reason is that niksnut didn't want gcc 4.7 in stdenv-updates. But I
created this branch to push into the direction of getting it into
stdenv-updates.

I asked for the gcc47 branch to be tested by hydra, but that also hasn't
happened.
