From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iso-image: normalize volumeID
Date: Tue, 31 Mar 2020 00:25:15 +0000
Message-ID: <83551.c606322909@nixpkgs.nixlore.dev>
In-Reply-To: <83551@nixpkgs.nixlore.dev>
References: <83551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83551#issuecomment-606322909
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Briefly looking at the ECMA document, it looks like the Joliet format only adds enhanced volume descriptor, which mainly loosens the file and directory identifiers but not the volume identifier.
