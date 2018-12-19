From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-mgmt-* packages don't build
Date: Wed, 19 Dec 2018 23:01:57 +0000
Message-ID: <52547.c448777656@nixpkgs.nixlore.dev>
In-Reply-To: <52547@nixpkgs.nixlore.dev>
References: <52547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52547#issuecomment-448777656
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` shows `nixops` and `nixopsUnstable` as the only dependencies, so I went ahead and pushed those reverts. I'll submit the updates as a separate PR.
