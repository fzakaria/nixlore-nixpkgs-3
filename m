From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobufc: enableParallelBuilding = true
Date: Sun, 27 Dec 2026 20:48:46 +0000
Message-ID: <607820.c8130131516@nixpkgs.nixlore.dev>
In-Reply-To: <607820@nixpkgs.nixlore.dev>
References: <607820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607820#issuecomment-8130131516
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I tried cmake, it needs quite some patching to fixup the install paths, even with that it's missing some soname links, and the include header layouts are off and etc. For reference this is the patch: 
[0001-protobuf-c-fixup-cmake-install-destinations.patch](https://github.com/user-attachments/files/36900941/0001-protobuf-c-fixup-cmake-install-destinations.patch)
