From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 07 Sep 2018 14:52:46 +0000
Message-ID: <46298.c419464735@nixpkgs.nixlore.dev>
In-Reply-To: <46298@nixpkgs.nixlore.dev>
References: <46298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46298#issuecomment-419464735
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that the "latest" version is published once a month, there is no real point in having that anywhere besides master. As soon as a NixOS/Nixpkgs release is split off and released after about a month's work, it's already an old version.
As far as I know the NixOS/Nixpkgs-releases take the whole master and not just a selection of packages, so we'd have to remove burp-latest from every release to avoid including the old version.
