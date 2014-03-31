From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs filesystem module support
Date: Mon, 31 Mar 2014 21:18:35 +0000
Message-ID: <2085.c39143392@nixpkgs.nixlore.dev>
In-Reply-To: <2085@nixpkgs.nixlore.dev>
References: <2085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2085#issuecomment-39143392
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would ilke to merge this PR. My only concern is that f2fs tools seem to be added to the system unconditionally. Is there maybe a way to add f2fs-related code to the system only if that feature is actually used?
