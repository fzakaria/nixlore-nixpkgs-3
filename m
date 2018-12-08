From: "timbess" <timbess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't open files from gvfs mount
Date: Sat, 08 Dec 2018 22:56:19 +0000
Message-ID: <50254.c445496096@nixpkgs.nixlore.dev>
In-Reply-To: <50254@nixpkgs.nixlore.dev>
References: <50254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50254#issuecomment-445496096
X-GitHub-Login: timbess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to work by running `pkill gvfsd`.

I noticed that after I did that nautilus actually shows results under "Networks" when it didn't before... this is strange.
