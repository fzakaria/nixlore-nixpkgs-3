From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.37 -> 2.4.38
Date: Tue, 26 Feb 2019 14:34:59 +0000
Message-ID: <55925.c467461468@nixpkgs.nixlore.dev>
In-Reply-To: <55925@nixpkgs.nixlore.dev>
References: <55925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55925#issuecomment-467461468
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed this was merged into staging 21 data ago #54862 but not master. Is apache supposed to go into staging before master? 

No, I wouldn't do it that way. I'd merge directly to `master`. 

> My question regarding backport to 18.09 still stands... do you know why 18.09 hasn't received apache updates in a while?

We don't update the stable branch unless the new version is backwards-compatible with a high degree of certainty. We don't want to break anyone's installation.
