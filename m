From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireshark: 2.6.6 -> 3.0.1 [RDY]
Date: Sun, 10 Mar 2019 22:27:05 +0000
Message-ID: <56776.c471360418@nixpkgs.nixlore.dev>
In-Reply-To: <56776@nixpkgs.nixlore.dev>
References: <56776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56776#issuecomment-471360418
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

There is the following line in `all-packages.nix` for `wireshark-qt`:

```nix
    qt5 = qt59;
```

Can you check if it is still necessary to pin a particular version of QT?
