From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik module has permission errors related to the unix socket it uses.
Date: Mon, 31 Jul 2017 23:43:28 +0000
Message-ID: <27704.c319227235@nixpkgs.nixlore.dev>
In-Reply-To: <27704@nixpkgs.nixlore.dev>
References: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-319227235
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That change to the docs would definitely clear things up - although I really should have read the module :)

I've got a potential fix for the default [here](https://github.com/dalaing/nixpkgs/tree/piwik-user-fix) along with the doc change you suggested.  I'm not really set up to test NixOS changes at the moment though, but if it looks good to you I can try to find a way.

It all seems to be working well now - thanks for your help!
