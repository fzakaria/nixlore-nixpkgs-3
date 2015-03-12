From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OracleJDK: use fetchurl instead of requireFile
Date: Thu, 12 Mar 2015 20:46:55 +0000
Message-ID: <6557.c78609489@nixpkgs.nixlore.dev>
In-Reply-To: <6557@nixpkgs.nixlore.dev>
References: <6557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6557#issuecomment-78609489
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerning licenses and EULAs in general, I just wonder how the licensing issue is handled for, e.g., printer or scanner drivers from HP, Samsung and so on? They seem to contain parts that are under a restrictive license, similar to OracleJDK, but are packed with automatic downloads in nixpkgs.
What do you think? Should those packages be changed? Or, can we change OracleJDK to have an automatic download as well?
