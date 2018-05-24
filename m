From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate fails to start unless QT_QPA_PLATFORM_PLUGIN_PATH is set
Date: Thu, 24 May 2018 15:43:55 +0000
Message-ID: <41026.c391762888@nixpkgs.nixlore.dev>
In-Reply-To: <41026@nixpkgs.nixlore.dev>
References: <41026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41026#issuecomment-391762888
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same `kate` hash:

    $ nix-shell -p kate --run 'file $(which kate)'
    /nix/store/pm35jrp2nagsj0cw88svj8k9pn94jmi4-kate-18.04.1/bin/kate: ELF 64-bit [ . . . ]
