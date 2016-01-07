From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 3.7.0 -> 3.7.1
Date: Thu, 07 Jan 2016 08:57:57 +0000
Message-ID: <12200.c169601602@nixpkgs.nixlore.dev>
In-Reply-To: <12200@nixpkgs.nixlore.dev>
References: <12200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12200#issuecomment-169601602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild impact is nontrivial due to mesa, so I think it might be better to go through staging. I tested noveau against 3.7.1 yesterday, so it probably won't introduce new mesa problems even though it won't solve [some other one](https://github.com/NixOS/nixpkgs/pull/11367#issuecomment-169450819).
