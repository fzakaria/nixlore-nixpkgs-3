From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jenkins: 2.138.1 -> 2.138.2
Date: Sat, 13 Oct 2018 10:36:17 +0000
Message-ID: <48312.c429530680@nixpkgs.nixlore.dev>
In-Reply-To: <48312@nixpkgs.nixlore.dev>
References: <48312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48312#issuecomment-429530680
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative to this upgrade script would be to rely on [nixpkgs-update](https://github.com/ryantm/nixpkgs-update) from @ryantm. But there are two problems with this AFAICS:

1) We'd need to build from source (we might consider this a good thing though?)
2) Repology [does not distinguish](https://repology.org/metapackage/jenkins/versions) the stable (LTS) Jenkins channel so this might force us to track the weekly channel instead
