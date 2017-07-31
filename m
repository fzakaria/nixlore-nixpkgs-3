From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik module has permission errors related to the unix socket it uses.
Date: Mon, 31 Jul 2017 08:53:46 +0000
Message-ID: <27704.c319007952@nixpkgs.nixlore.dev>
In-Reply-To: <27704@nixpkgs.nixlore.dev>
References: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-319007952
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `webServerUser` has an example but not a default.

I can address that in a PR if that is helpful.
