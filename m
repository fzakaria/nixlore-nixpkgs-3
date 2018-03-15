From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspino: fix build
Date: Thu, 15 Mar 2018 12:05:38 +0000
Message-ID: <36933.c373353908@nixpkgs.nixlore.dev>
In-Reply-To: <36933@nixpkgs.nixlore.dev>
References: <36933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36933#issuecomment-373353908
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I know about this pattern, however I’ve mainly observed this with frequently used libraries where several versions are under active development or maintenance.

The bump of libglucose was IMO the right decision as 4.0 is way outdated ATM. However if that approach is considered as general rule, I can fix the libglucose derivation accordingly:)
