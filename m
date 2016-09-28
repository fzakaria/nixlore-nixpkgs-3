From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk7: mark as broken since it is end of life (16.09)
Date: Wed, 28 Sep 2016 21:54:03 +0000
Message-ID: <19056.c250311999@nixpkgs.nixlore.dev>
In-Reply-To: <19056@nixpkgs.nixlore.dev>
References: <19056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19056#issuecomment-250311999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Therefore, on master we should _remove_ it instead of marking it broken, I believe. EDIT: `meta.broken` seems acceptable for 16.09.
