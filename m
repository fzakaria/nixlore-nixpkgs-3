From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: only try to remove non-overlayfs dirs
Date: Fri, 15 Apr 2016 14:30:36 +0000
Message-ID: <14720.c210483755@nixpkgs.nixlore.dev>
In-Reply-To: <14720@nixpkgs.nixlore.dev>
References: <14720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14720#issuecomment-210483755
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realised this PR is the same as removing the rmdir call completely. Not a solution!
