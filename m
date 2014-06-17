From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Do not use static-libgcc flag on Darwin
Date: Tue, 17 Jun 2014 06:51:13 +0000
Message-ID: <2983.c46272954@nixpkgs.nixlore.dev>
In-Reply-To: <2983@nixpkgs.nixlore.dev>
References: <2983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2983#issuecomment-46272954
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this was introduced to break links to bootstrapping paths 3fa51ac56a, which probably won't matter for darwin.
