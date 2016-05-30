From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shinken: init at 2.4.3
Date: Mon, 30 May 2016 05:17:48 +0000
Message-ID: <14283.c222413170@nixpkgs.nixlore.dev>
In-Reply-To: <14283@nixpkgs.nixlore.dev>
References: <14283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14283#issuecomment-222413170
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, the issue with shinken is that it tries to handle both install as well as various system admin functions on its own - it's really quite messy. I unfortunately haven't had any time to work on this (we are deploying on Debian at the moment which works OK) but will towards the end of June.
