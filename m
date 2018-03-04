From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for mkDerivation
Date: Sun, 04 Mar 2018 04:32:56 +0000
Message-ID: <18678.c370201377@nixpkgs.nixlore.dev>
In-Reply-To: <18678@nixpkgs.nixlore.dev>
References: <18678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18678#issuecomment-370201377
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm confused why the manual itself says that buildInputs is confusing "A less confusing solution to this would be nice.".

Is it safe to say that statically and dynamically linked code would be used at the runtime of the package. What about deps that just need to provide executables on the PATH on the runtime? Should this then be in the `propagatedBuildInputs`?
