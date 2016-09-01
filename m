From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS switches to a terminal from X11 on switch
Date: Thu, 01 Sep 2016 09:00:37 +0000
Message-ID: <18158.c244019181@nixpkgs.nixlore.dev>
In-Reply-To: <18158@nixpkgs.nixlore.dev>
References: <18158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18158#issuecomment-244019181
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone who wants a quick fix, just run (as root)
`dumpkeys | sed "s/Incr_Console/Right/g; s/Decr_Console/Left/g" | loadkeys`
