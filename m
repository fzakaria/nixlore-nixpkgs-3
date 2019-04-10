From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.14.6 -> 1.16.0
Date: Wed, 10 Apr 2019 05:01:00 +0000
Message-ID: <59249.c481534246@nixpkgs.nixlore.dev>
In-Reply-To: <59249@nixpkgs.nixlore.dev>
References: <59249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59249#issuecomment-481534246
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has already been bumped in staging https://github.com/NixOS/nixpkgs/commit/99d4472db23d4577d1ffb00c30565a98da8dac9f

However I'm seeing another path fixed in the patch
```
if (!nms_ibft_reader_load_blocks ("@openiscsi@/bin/iscsiadm", &blocks, &error)) {
```

Didn't read the source too see if it really needs to be fixed, but maybe it should.
