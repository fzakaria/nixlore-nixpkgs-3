From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Mon, 13 Apr 2020 20:08:10 +0000
Message-ID: <84189.c613073160@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-613073160
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update @matthiasbeyer 

I made one more small change recently: can you add a line
```
ln -sf ${cfg.package}/config/default.yaml ${cfg.dataDir}/config/default.yaml
```
just after the similar one in the `script` of the systemd configuration? ref: https://github.com/Chocobozzz/PeerTube/issues/2614#issuecomment-611930969
