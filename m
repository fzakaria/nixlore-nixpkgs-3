From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix for infinite recursion in VCS_INFO_detect_p4
Date: Tue, 29 Jan 2019 02:42:56 +0000
Message-ID: <54831.c458385938@nixpkgs.nixlore.dev>
In-Reply-To: <54831@nixpkgs.nixlore.dev>
References: <54831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54831#issuecomment-458385938
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* It causes error or segfault in popular configurations
* It has also been applied in other distributions, or at least Debian.

Question seems a bit unfair?  I mean presumably this fix is at least motivated by impacting the submitting user.  While yes we don't chase every commit I don't think we're so release-only that we leave breakage with known upstream fixes?

FWIW this was also fixed almost immediately after 5.7 was posted.  I'd be running with this patch myself if I didn't kludge around the issue in my config already :).
