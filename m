From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Sat, 24 Aug 2019 07:16:03 +0000
Message-ID: <65029.c524527706@nixpkgs.nixlore.dev>
In-Reply-To: <65029@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#issuecomment-524527706
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it easier and more portable to always use `cc`?  (Unless you depend on some gcc-specific properties.)
