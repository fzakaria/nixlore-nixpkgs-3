From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tasty-rerun build failure
Date: Sat, 05 Jan 2019 12:56:41 +0000
Message-ID: <53384.c451653339@nixpkgs.nixlore.dev>
In-Reply-To: <53384@nixpkgs.nixlore.dev>
References: <53384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53384#issuecomment-451653339
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manually changing tasty-rerun to the next version makes it build, but then git-annex fails to build because of https://git-annex.branchable.com/bugs/No_MonadFail_instance :(
