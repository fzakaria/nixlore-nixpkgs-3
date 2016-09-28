From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makewrapper: use case statement, fail on bad args
Date: Wed, 28 Sep 2016 23:04:29 +0000
Message-ID: <19061.c250326883@nixpkgs.nixlore.dev>
In-Reply-To: <19061@nixpkgs.nixlore.dev>
References: <19061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19061#issuecomment-250326883
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `test` is among bash builtins, so it shouldn't get called externally.
