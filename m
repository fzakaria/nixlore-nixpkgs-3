From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Fri, 10 May 2019 12:17:42 +0000
Message-ID: <56720.c491268587@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-491268587
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say it's fine to first bring feature parity between mysql and postgresql in this PR then sketch a solution to allow changing `ensureUsers` and `ensureDatabases` for both mysql and postgresql.
