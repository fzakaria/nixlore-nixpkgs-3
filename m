From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Fri, 12 Oct 2018 13:47:23 +0000
Message-ID: <44441.c429331391@nixpkgs.nixlore.dev>
In-Reply-To: <44441@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#issuecomment-429331391
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above patch works. Thank you!

Another problem that concerns me is how to remove the default aliases defined in `environment.shellAliases`. I mean, for example, how to remove `l="ls -alh"` if it is not necessary.
