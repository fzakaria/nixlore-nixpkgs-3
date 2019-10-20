From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: CVE-2019-13232
Date: Sun, 20 Oct 2019 18:34:09 +0000
Message-ID: <71401.c544279170@nixpkgs.nixlore.dev>
In-Reply-To: <71401@nixpkgs.nixlore.dev>
References: <71401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71401#issuecomment-544279170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please rebase the changes ontop of staging, force push, and change the base branch to staging. I would like to avoid a situation where people building against master have to build 100s of packages to continue developing.
