From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Tue, 11 Aug 2026 15:17:47 +0000
Message-ID: <421765.c5255107324@nixpkgs.nixlore.dev>
In-Reply-To: <421765@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#issuecomment-5255107324
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260811151747.ZGLeZBkIN_czyc5f8FvsAYY3758_GmEDdnr1Yi5QDQo@z>

Thanks for review and approval.

The underlying issue for the build failure is the control package, which is still depending on python 3.12. See #543718. That needs to be fixed upstream IMHO.
