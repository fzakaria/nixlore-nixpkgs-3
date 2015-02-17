From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Tue, 17 Feb 2015 10:40:41 +0000
Message-ID: <6390.c74648333@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-74648333
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file `math.h` is typically provided by the system. I'm not sure why it's not found, and I'm not much of a Darwin whiz either. Maybe @joelteon, @copumpkin, or @jwiegley can help?
