From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat fails to build on OS X
Date: Fri, 19 Aug 2016 12:33:18 +0000
Message-ID: <9156.c241006220@nixpkgs.nixlore.dev>
In-Reply-To: <9156@nixpkgs.nixlore.dev>
References: <9156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9156#issuecomment-241006220
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfheen's fix in #13032 compiles on linux too, but that cmake flag should probably be put behind a isDarwin flag anyway.
