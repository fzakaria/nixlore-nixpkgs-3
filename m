From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module system: No shorthand imports syntax in submodules
Date: Thu, 05 Dec 2019 06:40:18 +0000
Message-ID: <70638.c561993926@nixpkgs.nixlore.dev>
In-Reply-To: <70638@nixpkgs.nixlore.dev>
References: <70638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70638#issuecomment-561993926
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/75031 you can turn off this odd behavior for specific submodules by replacing `types.submodule` with `types.fullSubmodule {}`, see https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-561993449
