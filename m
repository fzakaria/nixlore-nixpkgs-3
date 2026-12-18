From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: drop custom update script
Date: Fri, 18 Dec 2026 08:05:45 +0000
Message-ID: <604083.rc4974617507@nixpkgs.nixlore.dev>
In-Reply-To: <604083.rc4974501262@nixpkgs.nixlore.dev>
References: <604083@nixpkgs.nixlore.dev> <604083.rc4974501262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604083#discussion_r4974617507
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218080545.m2ys0EqlPAYSOckau3IdWkjWo1H2UjLjZckO1CjINLE@z>

> diff --git a/pkgs/by-name/op/opengist/package-lock.json b/pkgs/by-name/op/opengist/package-lock.json

It was always available in upstream repository. It was my mistake to add it in https://github.com/NixOS/nixpkgs/pull/586587 with git add (update script was creating the lock file in the package's directory, so it got added too).
