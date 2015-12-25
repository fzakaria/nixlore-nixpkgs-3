From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: Avoid depending on gcc for the darwin build
Date: Fri, 25 Dec 2015 20:50:35 +0000
Message-ID: <11949.c167261909@nixpkgs.nixlore.dev>
In-Reply-To: <11949@nixpkgs.nixlore.dev>
References: <11949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11949#issuecomment-167261909
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What linker is used by dmd on darwin? Wouldn't it be better to hardcode that path instead of gcc?
