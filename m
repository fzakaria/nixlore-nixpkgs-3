From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix typo that breaks resume
Date: Fri, 31 Jul 2015 15:44:53 +0000
Message-ID: <9056.c126729079@nixpkgs.nixlore.dev>
In-Reply-To: <9056@nixpkgs.nixlore.dev>
References: <9056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9056#issuecomment-126729079
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm sorry most of this thread is off topic.) I think we could have compilation for such things, as we don't allow in-place modification anyway. To stay conservative, we might still leave the source along each executable. But even then I don't see a clear choice of language.
