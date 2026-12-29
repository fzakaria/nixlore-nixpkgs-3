From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] prowlarr: 3.1.0.5799 -> 3.2.1.5871
Date: Tue, 29 Dec 2026 06:45:19 +0000
Message-ID: <606941.c8177107472@nixpkgs.nixlore.dev>
In-Reply-To: <606941@nixpkgs.nixlore.dev>
References: <606941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606941#issuecomment-8177107472
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229064519.cf70iCE8FEqLvFcaA2zlf3WjpYOTRGADlTVFVgR2L2Y@z>

Sorry! The updated Prowlarr version pinned a newer SDK that was on master but hadn't reached stable yet.

This is fixed by #603818, which is merged into release-26.11 and should be hitting nixos-26.11 soon.
