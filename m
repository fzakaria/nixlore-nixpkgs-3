From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customizing vim breaks gvim and xxd symlinks
Date: Sat, 29 Jan 2022 23:46:15 +0000
Message-ID: <25970.c1025008601@nixpkgs.nixlore.dev>
In-Reply-To: <25970@nixpkgs.nixlore.dev>
References: <25970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25970#issuecomment-1025008601
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ideal, but as a bit of a workaround:

`alias vimdiff='vim -d'`
`alias gvim='vim -g'`
`alias gvimdiff='vim -g -d'`

Not sure if there's a similar flag to make vim act like `xxd`, though.
