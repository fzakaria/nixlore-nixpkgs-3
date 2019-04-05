From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 08:46:58 +0000
Message-ID: <58997.c480198063@nixpkgs.nixlore.dev>
In-Reply-To: <58997@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#issuecomment-480198063
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a package that's used in the most basic build environment and thus causes massive rebuilds. Do I need to do anything wrt to directing this to the staging branch?
