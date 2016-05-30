From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: respect user-chosen output even with extraOutputsToInstall
Date: Mon, 30 May 2016 21:31:09 +0000
Message-ID: <15816.c222556824@nixpkgs.nixlore.dev>
In-Reply-To: <15816@nixpkgs.nixlore.dev>
References: <15816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15816#issuecomment-222556824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`removeAttrs gcc.cc.lib ["foo"]` should certainly work in your case, but it utilizes knowledge about `buildEnv` implementation...
