From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcrypt for hashedPassword(?)
Date: Fri, 10 Jun 2016 07:10:06 +0000
Message-ID: <11201.c225109500@nixpkgs.nixlore.dev>
In-Reply-To: <11201@nixpkgs.nixlore.dev>
References: <11201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11201#issuecomment-225109500
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole intended point is very simple: "standard" hashes are designed to cost few resources to compute, so attacks can be a bit faster, e.g. with special HW for it.
