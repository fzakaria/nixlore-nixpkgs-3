From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Fri, 30 Oct 2026 09:17:27 +0000
Message-ID: <573087.c6519290421@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6519290421
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030091727.tEHSc7F-z58e_RFV-iK7a_3F4oDITiLZzOfECLLQKQo@z>

Updated to 2.2.2 on top of #577286 and #571896, so it builds again. One sable-core test is skipped: it fails on 2.2.2, since the first event is no longer the pagination status it expects.
