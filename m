From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fish easily configurable as a default shell
Date: Sun, 06 Dec 2015 15:11:22 +0000
Message-ID: <5331.c162322899@nixpkgs.nixlore.dev>
In-Reply-To: <5331@nixpkgs.nixlore.dev>
References: <5331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-162322899
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@therealpxc Using the `export` function would make it accessible to the user, which she may not want. Plus, if the script one day uses a bash-specific feature, it would raise an error difficult to pin down.
IMHO, we should just replicate fenv as a compatibility hook.
