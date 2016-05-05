From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multi architecture ISO
Date: Thu, 05 May 2016 12:39:46 +0000
Message-ID: <15206.c217142573@nixpkgs.nixlore.dev>
In-Reply-To: <15206@nixpkgs.nixlore.dev>
References: <15206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15206#issuecomment-217142573
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-) I personally see very little motivation to allow 128-bit address space in foreseeable future. Actually, most usermode apps would still do well with 32-bit address space, as discussed around _x32 ABI_ for example.
