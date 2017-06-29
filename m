From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-t fails to build
Date: Thu, 29 Jun 2017 16:34:01 +0000
Message-ID: <26862.c312021884@nixpkgs.nixlore.dev>
In-Reply-To: <26862@nixpkgs.nixlore.dev>
References: <26862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26862#issuecomment-312021884
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this on unstable, seems to be fixed on master.

Looks like [this commit](3477f560279e362477f2620b6f9b825e919629d5) is what fixed it.
