From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Tue, 10 Mar 2020 07:39:08 +0000
Message-ID: <79699.c596946087@nixpkgs.nixlore.dev>
In-Reply-To: <79699@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#issuecomment-596946087
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pushed changes to set Python as a check phase input. Should be good to go.

Cool, thanks!
 
> Regarding the issues related to LLVM/GCC versions, they are:

Maybe it's worthwhile adding a short comment to the derivation above the respective dependencies with the links? Avoid that somebody has to hunt for PRs in the future to find these links ;).
