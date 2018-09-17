From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] Staging next
Date: Mon, 17 Sep 2018 13:04:05 +0000
Message-ID: <45941.c422006700@nixpkgs.nixlore.dev>
In-Reply-To: <45941@nixpkgs.nixlore.dev>
References: <45941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45941#issuecomment-422006700
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau it would cause another ~13k rebuilds and delay this iteration for several days - just to fix one package.  The point of  `staging-next` is exactly to avoid that and stabilize the build without starting over each time a commit is added...
