From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Wed, 01 Apr 2020 08:25:05 +0000
Message-ID: <83920.r385365260@nixpkgs.nixlore.dev>
In-Reply-To: <83920@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#pullrequestreview-385365260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Our builds also run with native CPU features so that `runInLinuxVM` is not that much of a regression. Otherwise the change looks good to me.

Reviewed-by: Mic92 <Mic92@users.noreply.github.com>
