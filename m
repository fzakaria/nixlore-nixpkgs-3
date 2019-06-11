From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Tue, 11 Jun 2019 09:52:50 +0000
Message-ID: <62933.c500771668@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500771668
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@athas Hacky way: `NIX_CFLAGS_COMPILE = [ "-UPIPE_SEARCH_DIR" "-DPIPE_SEARCH_DIR=\"${placeholder "drivers"}/lib/gallium-pipe\"" ];`
