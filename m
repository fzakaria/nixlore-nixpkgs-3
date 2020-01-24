From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enum4linux: init at 0.8.9
Date: Fri, 24 Jan 2020 21:04:33 +0000
Message-ID: <78311.c578301425@nixpkgs.nixlore.dev>
In-Reply-To: <78311@nixpkgs.nixlore.dev>
References: <78311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78311#issuecomment-578301425
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx a lot @aanderse for the great and detailed advice! I learned a lot from that :)

Especially 
```
wrapProgram $out/bin/enum4linux.pl \
      --prefix PATH : ${stdenv.lib.makeBinPath [ openldap samba ]}
```
is a really nice piece of magic. It helps me with another package I am currently struggling with.

Does the PR look better now?
