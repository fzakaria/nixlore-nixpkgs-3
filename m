From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Mon, 03 Dec 2018 19:47:01 +0000
Message-ID: <47678.c443844943@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-443844943
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah - I'm surprised it happens on 10.12. The symbol was added by Apple recently:

http://newosxbook.com/src.jl?tree=xnu-3789.70.16&file=/bsd/sys/stdio.h

But it should be there for 10.12. Maybe it needs it listed in the symbols list?
