From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: init at 1.26.1
Date: Thu, 13 Feb 2020 13:26:20 +0000
Message-ID: <76831.c585752886@nixpkgs.nixlore.dev>
In-Reply-To: <76831@nixpkgs.nixlore.dev>
References: <76831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76831#issuecomment-585752886
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just seen this by browsing nixpkgs. The purpose of `pkgs/build-support` is to hold functions that are used to build other things, but docker-slim itself is just a derivation. Can you move it somewhere else like `pkgs/applications/virtualization/docker-slim`?
