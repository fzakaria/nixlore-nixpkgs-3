From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: fix two CVEs
Date: Fri, 01 May 2020 13:49:37 +0000
Message-ID: <86468.c622396283@nixpkgs.nixlore.dev>
In-Reply-To: <86468@nixpkgs.nixlore.dev>
References: <86468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86468#issuecomment-622396283
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the correct way forward for a release. If we receive notice of enough unfixed/unfixable issues we might consider marking it as insecure but for now just fixing those we know about seems reasonable.
