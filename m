From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shinken: init at 2.4.3
Date: Wed, 30 Mar 2016 15:48:51 +0000
Message-ID: <14283.c203497806@nixpkgs.nixlore.dev>
In-Reply-To: <14283@nixpkgs.nixlore.dev>
References: <14283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14283#issuecomment-203497806
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. Is `shinken` used only as application, or mainly as a Python library? In case of the former it is often desired to keep it outside of `python-packages.nix` since this is mostly for libraries although there is no strict separation. 

Did you test whether all tests run?
