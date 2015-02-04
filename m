From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: added a derivation to install the terminfo only.
Date: Wed, 04 Feb 2015 14:21:35 +0000
Message-ID: <6141.c72861450@nixpkgs.nixlore.dev>
In-Reply-To: <6141@nixpkgs.nixlore.dev>
References: <6141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6141#issuecomment-72861450
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense to install the terminfo file in the derivation of termite (using multiple outputs)?
