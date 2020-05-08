From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptags: init at 0.3.2
Date: Fri, 08 May 2020 02:55:02 +0000
Message-ID: <85112.c625601568@nixpkgs.nixlore.dev>
In-Reply-To: <85112@nixpkgs.nixlore.dev>
References: <85112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85112#issuecomment-625601568
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, best to leave out `leaveDotGit` -- otherwise the build can see the newer commits/tags and potentially be polluted in an impure way.  

@grahamcofborg build ptags
