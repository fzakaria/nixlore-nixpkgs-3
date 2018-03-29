From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ngspice: Update to version 27
Date: Thu, 29 Mar 2018 17:36:21 +0000
Message-ID: <31372.c377313710@nixpkgs.nixlore.dev>
In-Reply-To: <31372@nixpkgs.nixlore.dev>
References: <31372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31372#issuecomment-377313710
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ngspice` derivation is now at 27 due to 9e3690e87ca2eb39f0fb8960a08d27583192aae3. `libngspice` still need to be updated, however, before this can happen we'll need to sort out the segfaults I noted above.
