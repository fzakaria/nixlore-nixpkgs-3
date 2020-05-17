From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] sway: fix gtk wrapper
Date: Sun, 17 May 2020 17:37:45 +0000
Message-ID: <88018.c629833858@nixpkgs.nixlore.dev>
In-Reply-To: <88018@nixpkgs.nixlore.dev>
References: <88018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88018#issuecomment-629833858
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elyhaka you somehow cherry-picked another commit that is not in Nixpkgs (**edit:** I just remembered that I used squash and merge). The original commit should be in the master branch of NixOS/nixpkgs, i.e. cdfad5ad841472941ee4a8f25fe05ad312b3f929 in this case (sorry for having to point out this minor detail, but let's do this properly). If you want I could also take care of the backport.
