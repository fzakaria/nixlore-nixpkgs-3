From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix crash at startup with open source radeon drivers
Date: Fri, 25 Nov 2016 21:10:13 +0000
Message-ID: <20269.c263022745@nixpkgs.nixlore.dev>
In-Reply-To: <20269@nixpkgs.nixlore.dev>
References: <20269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20269#issuecomment-263022745
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the game "Wargame: European Escalation" for me.
```
relocation error: /home/freddy/.local/share/Steam/steamapps/common/Wargame European Escalation/Wargame: symbol ENGINE_load_builtin_engines, version OPENSSL_1.0.0 not defined in file libcrypto.so.1.0.0 with link time reference
```
