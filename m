From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Fri, 25 Nov 2016 07:03:25 +0000
Message-ID: <20669.c262892869@nixpkgs.nixlore.dev>
In-Reply-To: <20669@nixpkgs.nixlore.dev>
References: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669#issuecomment-262892869
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and sorry about the extra bits (extraLibraries or [] etc...) - I just realized that wasn't very pedagogical. They're not necessary for building it, I was just cleaning it up earlier to keep it more in line with other package specific override fixes.
