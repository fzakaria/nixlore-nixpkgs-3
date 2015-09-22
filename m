From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build i686 mesa with llvm 3.4
Date: Tue, 22 Sep 2015 06:21:08 +0000
Message-ID: <9983.c142190300@nixpkgs.nixlore.dev>
In-Reply-To: <9983@nixpkgs.nixlore.dev>
References: <9983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9983#issuecomment-142190300
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

10.6.8 had been staged in b868ec950d. With 3.7 I tested 10.6.7 last time IIRC, and it didn't go well with the R600 -> AMDGPU rename; I don't expect any 10.x to work. We might try the dev version 11.0.0 &ndash; that's likely to fix the renaming problem at least.
