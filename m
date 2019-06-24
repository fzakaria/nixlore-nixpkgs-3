From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mediawiki: init service to replace httpd subservice
Date: Mon, 24 Jun 2019 01:15:28 +0000
Message-ID: <62748.c504806708@nixpkgs.nixlore.dev>
In-Reply-To: <62748@nixpkgs.nixlore.dev>
References: <62748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62748#issuecomment-504806708
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, if we can export MEDIAWIKI_CONFIG into a shell automatically somehow, it will work.

```
    # for easy access to maintenance commands
    environment.variables.MEDIAWIKI_CONFIG = mediawikiConfig;
```
@redvers Please test and let me know if any other issues come up. Thanks for reporting!
