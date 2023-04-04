From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fortify hardening still overrides debug builds in many cases
Date: Tue, 04 Apr 2023 23:22:08 +0000
Message-ID: <60919.c1496716863@nixpkgs.nixlore.dev>
In-Reply-To: <60919@nixpkgs.nixlore.dev>
References: <60919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60919#issuecomment-1496716863
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 maybe we should implicitly disabled the fortify hardening if the build type is debug? That seems to be the most logical solution, IIUC.
