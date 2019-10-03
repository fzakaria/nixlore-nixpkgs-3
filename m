From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: e2fsprogs-1.45.3: 1 advisory
Date: Thu, 03 Oct 2019 00:48:45 +0000
Message-ID: <70087.c537739766@nixpkgs.nixlore.dev>
In-Reply-To: <70087@nixpkgs.nixlore.dev>
References: <70087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70087#issuecomment-537739766
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version in 19.03 is also impacted, so we'll need to backport the patch there. NVD says the vuln only impacts 1.45.3 but the original vuln report (https://talosintelligence.com/vulnerability_reports/TALOS-2019-0887) clearly says 1.43.3 - 1.45.3... meh.

For 19.09 should we bump the version or just backport the bugfix?
