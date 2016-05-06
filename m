From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Don't kill kthreads during bootup
Date: Fri, 06 May 2016 18:09:38 +0000
Message-ID: <15275.c217517717@nixpkgs.nixlore.dev>
In-Reply-To: <15275@nixpkgs.nixlore.dev>
References: <15275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15275#issuecomment-217517717
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, why not close the descriptors in stage2, for example? Then we have the full stage1 log
