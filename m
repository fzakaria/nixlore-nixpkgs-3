From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde_workspace: Adds missing buildInputs
Date: Wed, 13 Sep 2017 11:11:10 +0000
Message-ID: <29219.c329135539@nixpkgs.nixlore.dev>
In-Reply-To: <29219@nixpkgs.nixlore.dev>
References: <29219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29219#issuecomment-329135539
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plan is to remove the last KDE4 packages in December 2017 because at that time, KDE will stop updating kdelibs4. Until then, I have been removing pieces that are no longer needed. If `kde_workspace` is not required by any other package, we should just remove it; otherwise, we should get it back in working condition for now.
