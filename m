From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs tests are broken
Date: Wed, 04 Dec 2019 00:31:15 +0000
Message-ID: <74000.c561420099@nixpkgs.nixlore.dev>
In-Reply-To: <74000@nixpkgs.nixlore.dev>
References: <74000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74000#issuecomment-561420099
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. `error: attribute 'ipfs' in selection path 'nixosTests.ipfs' not found`. This is on latest master, b7c19e1b91. I don't think there's much of a chance I will fix the problem anyway; upstream has very distasteful coding practices that create lots of extra work downstream, here. Should we just remove the tests? or is that already done?
