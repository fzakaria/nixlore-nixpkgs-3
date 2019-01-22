From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk{2,3}-x11 fails to build on Darwin
Date: Tue, 22 Jan 2019 16:37:30 +0000
Message-ID: <54424.c456468434@nixpkgs.nixlore.dev>
In-Reply-To: <54424@nixpkgs.nixlore.dev>
References: <54424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54424#issuecomment-456468434
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk{2,3}-x11 is pretty much required in lots of places without extensive patching (fatal error: 'gdk/gdkx.h' file not found)
