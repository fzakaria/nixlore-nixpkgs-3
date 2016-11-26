From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper doesn't handle arguments specified in response files
Date: Sat, 26 Nov 2016 10:26:32 +0000
Message-ID: <11762.c263055929@nixpkgs.nixlore.dev>
In-Reply-To: <11762@nixpkgs.nixlore.dev>
References: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762#issuecomment-263055929
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems almost all the failures is just a failing guile test on i686-linux which I can't reproduce locally (probably appears randomly).
