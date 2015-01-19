From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: criu package requires CONFIG_CHECKPOINT_RESTORE kernel option to work
Date: Mon, 19 Jan 2015 21:52:57 +0000
Message-ID: <3982.c70567847@nixpkgs.nixlore.dev>
In-Reply-To: <3982@nixpkgs.nixlore.dev>
References: <3982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3982#issuecomment-70567847
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should mark criu as broken while CONFIG_CHECKPOINT_RESTORE is not enabled.
