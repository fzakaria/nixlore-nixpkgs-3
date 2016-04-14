From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace ad-hoc output splitting hacks with multiple outputs
Date: Thu, 14 Apr 2016 15:35:42 +0000
Message-ID: <14693.c210006295@nixpkgs.nixlore.dev>
In-Reply-To: <14693@nixpkgs.nixlore.dev>
References: <14693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14693#issuecomment-210006295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC go packages often override `outputs` attribute in the resulting attrmap. Such use cases should be solved by setting `meta.outputsToInstall` instead, at least after merging https://github.com/NixOS/nix/pull/815. (EDITs: sentence clarity)
