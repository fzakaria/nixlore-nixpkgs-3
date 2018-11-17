From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sat, 17 Nov 2018 15:48:17 +0000
Message-ID: <50505.c439626619@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439626619
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now a backport of https://github.com/NixOS/nixpkgs/pull/50511, with `intl` disabled on darwin to a priori work around the issue.
