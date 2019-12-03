From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djvulibre: patching multiple CVEs
Date: Tue, 03 Dec 2019 14:13:54 +0000
Message-ID: <74875.c561185501@nixpkgs.nixlore.dev>
In-Reply-To: <74875@nixpkgs.nixlore.dev>
References: <74875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74875#issuecomment-561185501
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, seems like `gscan2pdf` is fine, just that the test-suite is a bit load/timing sensitive and with high system load during `nix-review` not enough iterations of some tests could happen within desired timespan.
