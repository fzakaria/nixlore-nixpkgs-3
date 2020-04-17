From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] Staging next
Date: Fri, 17 Apr 2020 11:56:55 +0000
Message-ID: <84442.c615204585@nixpkgs.nixlore.dev>
In-Reply-To: <84442@nixpkgs.nixlore.dev>
References: <84442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84442#issuecomment-615204585
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are apparently some python regressions that break e.g. [nixops](https://hydra.nixos.org/build/116501746).  One way might be to migrate anything important away from python2 anyway, but pyopenssl might be too important...
