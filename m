From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: math command is missing bc
Date: Sat, 03 Oct 2015 19:11:17 +0000
Message-ID: <10141.c145279674@nixpkgs.nixlore.dev>
In-Reply-To: <10141@nixpkgs.nixlore.dev>
References: <10141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10141#issuecomment-145279674
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is  on unstable already. Problem is `math` is implemented as a fish file and probably calls `command bc` somewhere.
