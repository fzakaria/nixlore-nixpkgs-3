From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.*: Assertion against building for Darwin
Date: Fri, 17 Jan 2020 20:11:32 +0000
Message-ID: <77952.c575777466@nixpkgs.nixlore.dev>
In-Reply-To: <77952@nixpkgs.nixlore.dev>
References: <77952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77952#issuecomment-575777466
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://stackoverflow.com/a/52845392/6605742 it doesn't, so I now switched to `buildPlatform.isLinux`
