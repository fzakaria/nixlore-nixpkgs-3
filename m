From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attr-2.4.48 causes various breakage due to deprecrated attr/xattr.h
Date: Fri, 11 Jan 2019 01:31:46 +0000
Message-ID: <53716.c453334871@nixpkgs.nixlore.dev>
In-Reply-To: <53716@nixpkgs.nixlore.dev>
References: <53716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53716#issuecomment-453334871
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW it seems that both Fedora and Gentoo are providing some sort of backward-compatibility shim for that header:

- https://src.fedoraproject.org/rpms/attr/blob/7244374ddecc5a63e336b6d3a96021c9fa14f4dd/f/attr.spec#_89
- https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-apps/attr/attr-2.4.48-r3.ebuild?id=077738eb8a9905827e615ddb1ac2e788337b1291#n75
