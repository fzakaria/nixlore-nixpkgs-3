From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-crypt brakes when updated and garbage collected
Date: Mon, 02 Oct 2017 21:44:59 +0000
Message-ID: <30034.c333674308@nixpkgs.nixlore.dev>
In-Reply-To: <30034@nixpkgs.nixlore.dev>
References: <30034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30034#issuecomment-333674308
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experienced this too, the workaround was just to edit `.git/config` to get rid of the absolute paths.

Your patch looks good!
