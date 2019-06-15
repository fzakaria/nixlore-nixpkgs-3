From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libelf: Add patch to prevent -Wundef warnings.
Date: Sat, 15 Jun 2019 17:03:51 +0000
Message-ID: <63166.c502383038@nixpkgs.nixlore.dev>
In-Reply-To: <63166@nixpkgs.nixlore.dev>
References: <63166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63166#issuecomment-502383038
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the new code is not 100% equivalent (it has different meaning when the macro is defined to 0), but these macros are either defined to 1 or undefined by a generated header, so it does not matter.
