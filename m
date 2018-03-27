From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update JDK 9 and Eclipse to GTK 3
Date: Tue, 27 Mar 2018 21:10:59 +0000
Message-ID: <36703.c376676686@nixpkgs.nixlore.dev>
In-Reply-To: <36703@nixpkgs.nixlore.dev>
References: <36703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36703#issuecomment-376676686
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be fine to move jdk9 to gtk3+ personally (though I don't use a lot of the GTK/UX components admittedly, I often run headless). However, I think the `jdk9` package is not really long for this world as it's been EOL'd.

But it would be nice not to drop this patch on the floor and force a rebase, provided it can build fine and downstream packages are OK.

I wonder if this makes any (noticeable) impact on closure size...
