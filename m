From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Fri, 13 Sep 2019 06:20:28 +0000
Message-ID: <68620.c531113716@nixpkgs.nixlore.dev>
In-Reply-To: <68620@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-531113716
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>And things like `auto-patchelf-hook` are not filtered out. Weirdly, Repology [ignores it](https://repology.org/projects/?search=auto-patchelf-hook), even though I did not see any relevant ignore rule.

Given the attention to version availability, a completely unique name without version might be enough to ignore by default.
