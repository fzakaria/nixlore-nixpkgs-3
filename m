From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcrypt for hashedPassword(?)
Date: Fri, 10 Jun 2016 07:14:42 +0000
Message-ID: <11201.c225110208@nixpkgs.nixlore.dev>
In-Reply-To: <11201@nixpkgs.nixlore.dev>
References: <11201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11201#issuecomment-225110208
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some distros that (optionally) support e.g. that desired bcrypt scheme, so if anyone is interested, the best step forward is to find it and file a PR adding the support to our glibc/pam or wherever it should go. I see no reason not to accept such a patch in general. (I read about OpenSUSE and Debian having it.)
