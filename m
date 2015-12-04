From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: cycle in store involving fontconfig
Date: Fri, 04 Dec 2015 10:56:06 +0000
Message-ID: <11405.c161937003@nixpkgs.nixlore.dev>
In-Reply-To: <11405@nixpkgs.nixlore.dev>
References: <11405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11405#issuecomment-161937003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that allowing cycles here would completely defeat the purpose of splitting into multiple outputs.
