From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: disable Python metadata check
Date: Fri, 25 Dec 2026 15:39:00 +0000
Message-ID: <607213.c8070112141@nixpkgs.nixlore.dev>
In-Reply-To: <607213@nixpkgs.nixlore.dev>
References: <607213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607213#issuecomment-8070112141
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is curious that it only became an issue after the update. For the record, the commit which introduced this behavior is one of the following: https://github.com/NixOS/nixpkgs/commit/657d4d59f36369f8ffb9ee95b44796e5033bed97 https://github.com/NixOS/nixpkgs/commit/b330564f151e2fb2b13b62329ae0823a09f0086c https://github.com/NixOS/nixpkgs/commit/24fbf2a09bd629f59a052a1d7eaa695d2dd216a3
