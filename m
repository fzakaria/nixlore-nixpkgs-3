From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblouis: 3.11.0 -> 3.12.0
Date: Sun, 08 Dec 2019 19:03:54 +0000
Message-ID: <75267.c562981317@nixpkgs.nixlore.dev>
In-Reply-To: <75267@nixpkgs.nixlore.dev>
References: <75267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75267#issuecomment-562981317
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs, but may be missing some runtime dependencies. Eg: lou_maketable requires patgen. Someone with more domain knowledge should review.
