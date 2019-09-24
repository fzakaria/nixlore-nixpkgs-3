From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Yubico local auth
Date: Tue, 24 Sep 2019 00:40:31 +0000
Message-ID: <67748.c534338881@nixpkgs.nixlore.dev>
In-Reply-To: <67748@nixpkgs.nixlore.dev>
References: <67748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67748#issuecomment-534338881
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! I haven't confirmed it works, but it doesn't look like it'd regress for the non-local case anyway :).

Thanks!

By the way, do you know a reason to prefer using yubico-pam locally vs pam_u2f ? Not being sure of the trade-offs is at least partially why local wasn't supported earlier. It's a good change regardless, IMO :).

FWIW I've been using pam_u2f built against libfido2, I was hoping the software involved would cuta  release before sending upstream.... xD.

Anyway looks good, let me know if you have thoughts about how they compare but that's not important ;).
