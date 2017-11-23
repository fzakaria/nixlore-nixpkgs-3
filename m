From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeronet: init at 0.6.0
Date: Thu, 23 Nov 2017 11:44:11 +0000
Message-ID: <31910.r78692121@nixpkgs.nixlore.dev>
In-Reply-To: <31910@nixpkgs.nixlore.dev>
References: <31910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910#pullrequestreview-78692121
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is one of those packages where the authors think its a good idea to bundle everything and do updating from within the application, see https://github.com/HelloZeroNet/ZeroNet/issues/382.

This is likely going to need quite some patching to get rid of vendored dependencies. They also do some `sys.path`. manipulation in `zeronet.py` I saw.
