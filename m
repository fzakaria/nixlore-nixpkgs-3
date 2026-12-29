From: "telans" <telans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Tue, 29 Dec 2026 13:34:45 +0000
Message-ID: <604374.c8187252731@nixpkgs.nixlore.dev>
In-Reply-To: <604374@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#issuecomment-8187252731
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229133445.e4bRSdAE3im8Oni5pZLnVZ4dmvWYAx94mjQW9o1QOHI@z>

Tested and this PR sets everything to "External" for me. The module can already set `UPDATE__MECHANISM=external` but *arr apps ignore it due to requiring a case-sensitive "External". It's a bug for sure, but not sure what should happen to that variable when this lands.
