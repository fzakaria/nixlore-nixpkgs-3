From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creduce: init at 2.6.0
Date: Sat, 11 Feb 2017 21:36:23 +0000
Message-ID: <22680.c279177528@nixpkgs.nixlore.dev>
In-Reply-To: <22680@nixpkgs.nixlore.dev>
References: <22680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22680#issuecomment-279177528
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review and for alerting me to the Darwin failure--I've attempted to fix it, let's see what Travis says this time :).

EDIT: Looks like Darwin at least didn't die immediately, fingers crossed! https://api.travis-ci.org/jobs/200739313/log.txt?deansi=true
