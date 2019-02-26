From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.37 -> 2.4.38
Date: Tue, 26 Feb 2019 15:08:17 +0000
Message-ID: <55925.c467474611@nixpkgs.nixlore.dev>
In-Reply-To: <55925@nixpkgs.nixlore.dev>
References: <55925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55925#issuecomment-467474611
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> > I just noticed this was merged into staging 21 data ago #54862 but not master. Is apache supposed to go into staging before master?
> 
> No, I wouldn't do it that way. I'd merge directly to `master`.
> 
> > My question regarding backport to 18.09 still stands... do you know why 18.09 hasn't received apache updates in a while?
> 
> We don't update the stable branch unless the new version is backwards-compatible with a high degree of certainty. We don't want to break anyone's installation.

@peti thanks for clarification! Apache minor version updates are supposed to be backwards-compatible. Have issues happened in the past which makes you think a minor version update in apache will cause breakage? This seems especially worth while to push into 18.09 because of the 2 CVEs which potentially impact us.
