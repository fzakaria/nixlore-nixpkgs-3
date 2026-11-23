From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goland: 2026.3.0.1 -> 2026.3.2
Date: Mon, 23 Nov 2026 16:27:13 +0000
Message-ID: <585984.c7107156828@nixpkgs.nixlore.dev>
In-Reply-To: <585984@nixpkgs.nixlore.dev>
References: <585984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585984#issuecomment-7107156828
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123162713.pkLExgnagh3fgoml_ybjP6h639snn-39LcHj53E2GiA@z>

This actually seems to resolve CVEs CVE-2026-118697 and CVE-2026-118696.

Edit: No, it seems https://www.jetbrains.com/privacy-security/issues-fixed/?product=DataGrip is just wrong, according to CVE-2026-118696 is already fixed in 2026.2.4 and the first is only relevant when using Toolbox.
