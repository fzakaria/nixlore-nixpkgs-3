From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.2.7 -> 2.4.0
Date: Tue, 01 Aug 2017 16:31:49 +0000
Message-ID: <27832.c319424637@nixpkgs.nixlore.dev>
In-Reply-To: <27832@nixpkgs.nixlore.dev>
References: <27832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27832#issuecomment-319424637
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix I ran into the same Qt issue with sddm. I think it's related to https://github.com/NixOS/nixpkgs/pull/27427/commits/dce958ac396e88c09d5b19c284f41eef68f54ce7 (which was a fix for https://github.com/NixOS/nixpkgs/commit/3cb745d5a69018829ac15f7d5a508135f6bda123 ) and https://github.com/NixOS/nixpkgs/commit/b087618ac06256cb3c06278e7eaba45841f4ea91 being applied at the same time.

I'm trying to confirm this but rebuilding takes a while.

cc @ttuegel
