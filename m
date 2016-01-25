From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar: improvements
Date: Mon, 25 Jan 2016 21:35:27 +0000
Message-ID: <10306.c174673911@nixpkgs.nixlore.dev>
In-Reply-To: <10306@nixpkgs.nixlore.dev>
References: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306#issuecomment-174673911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so my conclusion is that we should document that `lib.overrideDerivation` is better not used and suggest the other one instead? Or maybe even remove/hide the first one?
