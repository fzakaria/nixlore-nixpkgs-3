From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixopsUnstable: 1.7pre2764_932bf4 -> 2.0.0-pre
Date: Mon, 25 Jan 2021 15:24:13 +0000
Message-ID: <83548.c766893007@nixpkgs.nixlore.dev>
In-Reply-To: <83548@nixpkgs.nixlore.dev>
References: <83548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83548#issuecomment-766893007
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect these files to go in `pkgs/applications/networking/cluster/`, alongside `terraform` and `docker-machine`.
A clustered networking application isn't super accurate, but at least consistent with similar apps. NixOps certainly isn't a package management tool.

Perhaps it needs a lockfile update because it's been six months

Other than these two things it looks good to me.
