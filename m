From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 16:05:38 +0000
Message-ID: <73151.c555577002@nixpkgs.nixlore.dev>
In-Reply-To: <73151@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#issuecomment-555577002
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build in Darwin error:
```
hash mismatch in fixed-output derivation '/nix/store/4sbk3xxwykvkk3i29ww129ysin6d5q33-source':
  wanted: sha256:1rx6kqws9ml8zlla2s6b9rkd552xm6l5libjns4apqygbckv7184
  got:    sha256:1n73vddmrga5j1y1hwxnblx8a1cpjrx35f07ihd5g353m3vrxwjj
```
@etu any ideas?
