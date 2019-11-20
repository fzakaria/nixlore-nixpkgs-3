From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: subversion-1.12.2: 2 advisories
Date: Wed, 20 Nov 2019 13:29:31 +0000
Message-ID: <73684.c556003646@nixpkgs.nixlore.dev>
In-Reply-To: <73684@nixpkgs.nixlore.dev>
References: <73684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73684#issuecomment-556003646
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong identification -> those CVE concerns the `subversion` plugin for Jenkins.
We don't ship this as a package, it's bundled into Jenkins WAR.
Jenkins version on unstable and 19.09 is not outdated.
