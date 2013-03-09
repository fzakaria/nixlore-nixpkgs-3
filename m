From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox seems to have a runtime dependency on "which"
Date: Sat, 09 Mar 2013 23:16:39 +0000
Message-ID: <267.c14672788@nixpkgs.nixlore.dev>
In-Reply-To: <267@nixpkgs.nixlore.dev>
References: <267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267#issuecomment-14672788
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about replacing "which" with "command -v"? I just did that in graphviz/vimdot: https://github.com/NixOS/nixpkgs/pull/366
