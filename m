From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: w3m as an package downloader
Date: Mon, 13 Jun 2016 09:00:43 +0000
Message-ID: <16163.c225525335@nixpkgs.nixlore.dev>
In-Reply-To: <16163@nixpkgs.nixlore.dev>
References: <16163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16163#issuecomment-225525335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That depends what you mean by "loading packages". Package sources are typically realized by `fetchurl`, which is implemented in nixpkgs.
