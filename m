From: "tdimiduk" <tdimiduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: add misssing which dependency
Date: Fri, 13 May 2016 11:56:50 +0000
Message-ID: <15432.c219023513@nixpkgs.nixlore.dev>
In-Reply-To: <15432@nixpkgs.nixlore.dev>
References: <15432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15432#issuecomment-219023513
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't need to be there to build, only at runtime, should I still use a build input for that?

Do I just add it to the propagatedBuildInputs line, or do I add a seperate buildInputs line?
