From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: make sip-module name overridable
Date: Thu, 27 Dec 2018 20:07:23 +0000
Message-ID: <52956.c450221570@nixpkgs.nixlore.dev>
In-Reply-To: <52956@nixpkgs.nixlore.dev>
References: <52956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52956#issuecomment-450221570
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you include both in the same Python env they each provide the "same" dist-info folder.
