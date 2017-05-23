From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add piwik package and service
Date: Tue, 23 May 2017 15:04:29 +0000
Message-ID: <25266.c303427581@nixpkgs.nixlore.dev>
In-Reply-To: <25266@nixpkgs.nixlore.dev>
References: <25266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25266#issuecomment-303427581
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebasing on master did fix it. Strange.

With socket auth correctly set up, users of piwik would enter in the unix user password of the piwik user in the setup dialog, right?

Anything else you'd like me to test,  now that I've got the app going?

That said I think this is worthy to pull request.
