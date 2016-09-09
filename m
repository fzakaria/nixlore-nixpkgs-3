From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libiconv-osx is borken on macOS 10.12 Sierra
Date: Fri, 09 Sep 2016 11:42:39 +0000
Message-ID: <18461.c245890615@nixpkgs.nixlore.dev>
In-Reply-To: <18461@nixpkgs.nixlore.dev>
References: <18461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18461#issuecomment-245890615
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I agree. The problem is that I looked really carefully at the offending dylib and I can’t see anything wrong with it. The symbol table is completely within `__LINKEDIT`, so I have no idea in which sense it “underruns” it. Is there any way to obtain the new sources of dyld or will we have to wait for the official release?
