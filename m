From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Fri, 04 Jun 2021 18:22:18 +0000
Message-ID: <63708.c854918764@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-854918764
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crazy idea: Periodically assimilate the clear-linux optimisation declarations and add an attr to mkDerivation that lets you delare a clear-linux package name to automatically apply the optimisations (clflags, patches etc.) of.
