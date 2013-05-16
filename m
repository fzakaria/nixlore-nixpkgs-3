From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use requireFile instead of fetchurl for jdk6-linux
Date: Thu, 16 May 2013 09:02:55 +0000
Message-ID: <537.c17989537@nixpkgs.nixlore.dev>
In-Reply-To: <537@nixpkgs.nixlore.dev>
References: <537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537#issuecomment-17989537
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I forgot one more thing, to be perfectly correct. We should make the result non-redistributable (e.g. by hydra) so everyone has to agree with the license. Does anyone remember how to do this?
