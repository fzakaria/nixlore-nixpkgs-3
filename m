From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nVidia prime results in missing symbols
Date: Fri, 15 May 2020 05:13:44 +0000
Message-ID: <87859.c629031440@nixpkgs.nixlore.dev>
In-Reply-To: <87859@nixpkgs.nixlore.dev>
References: <87859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87859#issuecomment-629031440
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That isn't the cause of the error, you're going to have add more information (output of `glxinfo`, how you setup PRIME offload, output of `xrandr --listproviders` for starters).
