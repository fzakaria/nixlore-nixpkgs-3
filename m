From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.3 -> 2.13.2
Date: Mon, 23 Nov 2026 09:13:18 +0000
Message-ID: <590575.c7096369366@nixpkgs.nixlore.dev>
In-Reply-To: <590575@nixpkgs.nixlore.dev>
References: <590575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590575#issuecomment-7096369366
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123091318.Cad7QyVl-q6z89h6lfT-3iZWAcBG2zyEekyaMFsREpc@z>

Thanks for preparing the update. Do we really want to enable both IPMI plugins by default on Linux? I think only the new go based plugin should be shipped by default and FreeIPMI an optional fallback. I haven't checked the logs when running this config yet. Currently running a `nixpkgs-review`.
