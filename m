From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 15:44:33 +0000
Message-ID: <429780.c3386391076@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#issuecomment-3386391076
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009154433.iLWvmBlTug7qQ_zgXBCgvpmFb3pSCu8FEMg9McikG24@z>

https://github.com/webishdev/fail2ban-dashboard/commit/2a2e5453ca0e8cbbb21086f952ea07b6357c24c3 is unreleased, default path of the fail2ban socket in nixos is not in `/var/run`, so we need this patch. Maybe we should draft the PR until a new version is released? Drafting for now at least
