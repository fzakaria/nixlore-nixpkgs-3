From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gitlab: 12.1.6 -> 12.3.0
Date: Wed, 02 Oct 2019 18:20:30 +0000
Message-ID: <69325.c537618136@nixpkgs.nixlore.dev>
In-Reply-To: <69325@nixpkgs.nixlore.dev>
References: <69325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69325#issuecomment-537618136
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it looks like the problem was stale initializers in `/run/gitlab/config/initializers`. Perhaps these should be wiped during startup?
