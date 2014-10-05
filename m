From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New packages: claws-mail-3.10.1, libetpan-1.5.
Date: Sun, 05 Oct 2014 13:36:12 +0000
Message-ID: <4381.c57936210@nixpkgs.nixlore.dev>
In-Reply-To: <4381@nixpkgs.nixlore.dev>
References: <4381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4381#issuecomment-57936210
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can someone access the enable flags ? e.g. enablePgp

clawsMail = {
    enablePgp = true;
};

in .nixpkgs/config.nix does not work for me.
