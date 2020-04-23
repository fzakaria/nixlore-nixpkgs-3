From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-web: use default Nixpkgs Django
Date: Thu, 23 Apr 2020 20:17:36 +0000
Message-ID: <84896.c618642812@nixpkgs.nixlore.dev>
In-Reply-To: <84896@nixpkgs.nixlore.dev>
References: <84896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84896#issuecomment-618642812
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some general rework on the module in progress, this is part of it so I'm definitely for this change — though as I mentioned upstream maybe we should remove the django dependency (since it's a transitive dependency) rather than loosening the version bounds? That said, I'm fine with merging this with an explanatory comment as @jonringer suggested (and I'm already using this effectively)
