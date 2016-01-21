From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Thu, 21 Jan 2016 16:07:16 +0000
Message-ID: <11817.c173618767@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-173618767
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I close this, as #12508 seems like an updated version? Or should I update this PR with that commit, since this one is against stable branch, and that one master?

And my vote is for handling the derivation enhancements separately. For now, this fix is a great improvement over what we have.
