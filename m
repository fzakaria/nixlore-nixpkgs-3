From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update dd agent
Date: Fri, 10 Mar 2017 12:27:50 +0000
Message-ID: <23682.c285657008@nixpkgs.nixlore.dev>
In-Reply-To: <23682@nixpkgs.nixlore.dev>
References: <23682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23682#issuecomment-285657008
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Could you put the `docker_1_10.nix` expression in `pkgs/tools/networking/dd-agent/` and import it straight into the `dd-agent` expression? As long as there's no other applications that need that specific version I don't think we should make it public.
