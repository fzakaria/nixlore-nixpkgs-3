From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpm: support on darwin
Date: Tue, 12 May 2015 13:47:17 +0000
Message-ID: <7808.c101288259@nixpkgs.nixlore.dev>
In-Reply-To: <7808@nixpkgs.nixlore.dev>
References: <7808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7808#issuecomment-101288259
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by 23f836615d510ba0e7346bb633575727c108353e, which made ncurses depend on gpm. I'm not sure it should do that on _any_ platform.
