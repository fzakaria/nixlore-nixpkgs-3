From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Tue, 30 May 2023 10:39:06 +0000
Message-ID: <44426.c1568202525@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-1568202525
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just use the `python.buildEnv` function which `withPackages` uses under the hood.
