From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mono/fixes
Date: Mon, 12 Mar 2018 15:37:40 +0000
Message-ID: <36711.c372353919@nixpkgs.nixlore.dev>
In-Reply-To: <36711@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711#issuecomment-372353919
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following fails to build:

```
  /nix/store/24bk39522rxl98jscl568fa73i7szl13-monodevelop-5.9.4.5.drv
  /nix/store/4gd786f36npc1i4zss96v7dkxyibikvn-ExtCore-0.8.46.drv
  /nix/store/jxrzgk46n44qhfcnlv6n5b3q3qd4gyaj-Newtonsoft.Json-6.0.8.drv
  /nix/store/7qiwwraaymfb6mlfvpsw90n9isnp57mm-Paket-1.18.2.drv
  /nix/store/yis61bmw8rw86hxp0wy4a9r2a1y8vmb3-FSharp.Compiler.Service-0.0.90.drv
  /nix/store/931g0cnbjqcq374hyk1jz80xcf5js523-Deedle-1.2.0.drv
  /nix/store/9hcd4jdnnyppmnw1hpr5farirzbcak76-openra-20180218.drv
  /nix/store/9jrdfsajykqnvqhg682hjg268rgiazvv-unity-editor-5.6.1xf1.drv
  /nix/store/a7zjskfihdhrc2jrv011gcnp612vic44-gdata-sharp-2.2.0.0.drv
  /nix/store/h1ncr8ckzxhaxvjm6da3afnk40hhfqqr-hyena-0.5.drv
  /nix/store/l84nm1555jjllv4sgv3p5ykq7fnh1765-FSharp.AutoComplete-0.18.2.drv
  /nix/store/n7i2zmbis79y736vaibyb2nmcsdrjbx2-nant-2015-11-15.drv
  /nix/store/npbn1ybbq275jqsc1b61lmnrwins9yyy-pdfmod-0.9.1.drv
  /nix/store/nygddif7hsxnz1dasirccqc797b70p57-mono-zeroconf-0.9.0.drv
  /nix/store/xlv7h5dsv78r708ibqz7slcdr48hphvi-Boogie-unstable-2017-01-03.drv
  /nix/store/svpixqv1dd1anl2rv7bk37c9xk3ph79j-Dafny-2.1.0.drv
```

Could check hydra what packages of this list where broken before?
I can then make an attempt to fix new breakages at least.
