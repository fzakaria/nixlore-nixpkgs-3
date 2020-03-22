From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skawarePackages: support static builds via pkgsStatic
Date: Sun, 22 Mar 2020 21:22:28 +0000
Message-ID: <79705.c602275229@nixpkgs.nixlore.dev>
In-Reply-To: <79705@nixpkgs.nixlore.dev>
References: <79705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79705#issuecomment-602275229
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> Interesting. Why?

Something about how arguments to CC are order dependent and missing symbols when linking (I’ve forgotten by now honestly and I kinda don’t want my brain to store this horrible information :( )
