From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages attempt to run `make check` while cross compiling
Date: Mon, 08 Jan 2018 15:04:21 +0000
Message-ID: <30437.c355990775@nixpkgs.nixlore.dev>
In-Reply-To: <30437@nixpkgs.nixlore.dev>
References: <30437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30437#issuecomment-355990775
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-) then `doCheckCross` or whatever, but probably not before some package actually manages to pass tests when cross-compiling...
