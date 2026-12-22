From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libarchive: 3.8.10 -> 3.8.12
Date: Tue, 22 Dec 2026 23:19:08 +0000
Message-ID: <605866.c7971542719@nixpkgs.nixlore.dev>
In-Reply-To: <605866@nixpkgs.nixlore.dev>
References: <605866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605866#issuecomment-7971542719
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, I thought these were mostly trivial changes and regular maintenance, so I put everything into a single commit. I checked the issue linked to the musl checks and saw it was fixed, so I re-enabled them and tested it

I added the XAR check because the tests passed even with XAR support missing, which could break downstream packages. But yeah, it makes more sense upstream and I shouldn't have buried it in the bump, my bad

I removed the check, split the commits and updated the PR description. I will be more careful next time

thanks for taking the time to review
