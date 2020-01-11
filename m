From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: 6.2.1 -> 7.0.1
Date: Sat, 11 Jan 2020 17:03:29 +0000
Message-ID: <76104.c573334463@nixpkgs.nixlore.dev>
In-Reply-To: <76104@nixpkgs.nixlore.dev>
References: <76104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76104#issuecomment-573334463
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Turbomack thanks! That’s exactly what I suggested, so I’m happy indeed.

Something else I wonder now is if we need to maintain several versions of bs-platform inside nixpkgs. Given the current derivation, folks who want to downgrade / upgrade can probably just override the src, or call buildBsPlatform themselves.
