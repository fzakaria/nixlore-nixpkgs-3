From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: libvorbis-1.3.6: 1 advisory
Date: Mon, 14 Sep 2020 06:05:26 +0000
Message-ID: <70109.c691832932@nixpkgs.nixlore.dev>
In-Reply-To: <70109@nixpkgs.nixlore.dev>
References: <70109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70109#issuecomment-691832932
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2018-10393: Upstream developer Ralph Giles [has confirmed that this is a duplicate of CVE-2017-14160](https://gitlab.xiph.org/xiph/vorbis/-/issues/2334#note_52200).  
  Fixed upstream at [018ca26d](https://gitlab.xiph.org/xiph/vorbis/-/commit/018ca26dece618457dd13585cad52941193c4a25), released as version 1.3.7.  
  Patched by nixpkgs at [15b14324](https://github.com/NixOS/nixpkgs/commit/15b143243537217fa2a7788cd5838889f207826d), included in nixos-20.03, nixos-20.09 and nixos-unstable.  
  See also a follow-up upstream commit [a9eb99a5](https://gitlab.xiph.org/xiph/vorbis/-/commit/a9eb99a5bd6f2d7da02d6cd13a428baf3a1bf48c).
