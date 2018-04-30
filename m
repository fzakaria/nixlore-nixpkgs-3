From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi: introduce unifiTesting and upgrade unifiLTS and unifiStable
Date: Mon, 30 Apr 2018 03:42:18 +0000
Message-ID: <39705.c385308169@nixpkgs.nixlore.dev>
In-Reply-To: <39705@nixpkgs.nixlore.dev>
References: <39705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39705#issuecomment-385308169
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to mention - I find using ```callPackages``` with a generic builder far easier to maintain and read than using a boolean flag which obviously also limits the options to 2...
