From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: CVE-2019-13232
Date: Fri, 19 Jul 2019 07:52:12 +0000
Message-ID: <64909.c513131386@nixpkgs.nixlore.dev>
In-Reply-To: <64909@nixpkgs.nixlore.dev>
References: <64909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64909#issuecomment-513131386
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth can this be a false positive for the test? The CVE fixed by that patch is actually preventing a zip bomb.
