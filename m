From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: Add logFailures option for adding pam_tally to su
Date: Sat, 30 Aug 2014 15:46:37 +0000
Message-ID: <2644.c53962012@nixpkgs.nixlore.dev>
In-Reply-To: <2644@nixpkgs.nixlore.dev>
References: <2644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2644#issuecomment-53962012
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the only missing stuff probably is an extra flags for tally options. But I don't use it, I only need pam_tally to count failures on my server. If anybody wants to add extra flags it can be done regardless of this PR.
