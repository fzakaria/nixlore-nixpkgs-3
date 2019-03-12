From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bpython depends on which
Date: Tue, 12 Mar 2019 21:07:39 +0000
Message-ID: <56941.c472181533@nixpkgs.nixlore.dev>
In-Reply-To: <56941@nixpkgs.nixlore.dev>
References: <56941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56941#issuecomment-472181533
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda it also tries to also call out to at least xclip (on Linux), pbcopy (on Darwin), and less - should we patch these in, too?
