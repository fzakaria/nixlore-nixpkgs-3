From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils broken again
Date: Thu, 29 Jun 2017 15:45:50 +0000
Message-ID: <26682.c312007893@nixpkgs.nixlore.dev>
In-Reply-To: <26682@nixpkgs.nixlore.dev>
References: <26682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26682#issuecomment-312007893
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GuillaumeSeren you're correct, I've fixed this issue [with this commit](https://github.com/NixOS/nixpkgs/pull/26939/commits/d339dc762c73564cfbd20ab6c9be803e9c12e1e0) as part of #26939 but the PR hasn't been merged yet (and it'll take some time for it to reach release channels from there).

AFAICT the issue was never fixed, it only appeared to work because of Hydra building on an out-of-date machine for that job.
