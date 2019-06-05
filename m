From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support patching nixpkgs
Date: Wed, 05 Jun 2019 09:21:27 +0000
Message-ID: <59990.r245894175@nixpkgs.nixlore.dev>
In-Reply-To: <59990@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990#pullrequestreview-245894175
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I find this a temporary solution, but still a useful change. I wish there was also a notion of "reverted" patch.

I agree with @edolstra that nixpkgs source trees should be managed by outer program. Eventually, in future, whenever someone comes to do that...

Reviewed-by: danbst <danbst@users.noreply.github.com>
