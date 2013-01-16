From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added jbig2enc.
Date: Wed, 16 Jan 2013 11:19:00 +0000
Message-ID: <265.c12314202@nixpkgs.nixlore.dev>
In-Reply-To: <265@nixpkgs.nixlore.dev>
References: <265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265#issuecomment-12314202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO tools/graphics is a better location but we're not much consistent anyway as most PDF-related stuff is in tools/typesetting.

The compression is probably only for lossless text-like algorithms.
