From: "mitchellh" <mitchellh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Tue, 12 May 2020 01:03:49 +0000
Message-ID: <87639.c627046814@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#issuecomment-627046814
X-GitHub-Login: mitchellh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternate idea I had but more invasive was to change `customize` or `vimWithRC` to accept a list of binary names to write a script for, i.e. `vimExecutables = [ "vim" "gvim" ]` or something so we could accommodate _additional_ binaries. But, it felt too invasive and difficult to maintain backwards compatibility.
