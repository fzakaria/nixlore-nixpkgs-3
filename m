From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Fri, 04 Dec 2026 15:44:30 +0000
Message-ID: <596488.c7416327297@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7416327297
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204154430.WXL5C-c49reTj4ivLJ2wd1Ql2JptEkzqCRBkDNJd2y4@z>

If anyone wants to test my Wine changes. The branch is https://github.com/reckenrode/nixpkgs/tree/push-xvrpkmyzolsk. 

I also have https://github.com/reckenrode/nixpkgs/tree/push-zvqsxwqntutx with support for including FEX in the Wine build. I’m not certain whether the Wine maintainers will allow it or prefer it to handled separately like DXVK, but it’s certainly easier for users if it’s included with Wine when they set up their prefixes.
