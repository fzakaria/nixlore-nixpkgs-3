From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build texlive.luatex on latest unstable
Date: Thu, 06 Oct 2016 15:41:42 +0000
Message-ID: <19301.c252002138@nixpkgs.nixlore.dev>
In-Reply-To: <19301@nixpkgs.nixlore.dev>
References: <19301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19301#issuecomment-252002138
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer: you probably want to depend on `texlive.combine { inherit (texlive) scheme-small luatex; }` or something similar.
