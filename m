From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Wed, 13 Jun 2018 07:57:52 +0000
Message-ID: <40399.c396849219@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-396849219
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cransom - the missing requests dependency must have been caused by rebasing onto latest master. Fixed now.

I'm currently running this code on my linode with the nginx and postgresql integrations. It seems to be fine.
