From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kde 4.13.1
Date: Thu, 12 Jun 2014 05:54:18 +0000
Message-ID: <2905.c45832667@nixpkgs.nixlore.dev>
In-Reply-To: <2905@nixpkgs.nixlore.dev>
References: <2905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2905#issuecomment-45832667
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While viewing build logs to find optional dependencies you may have a look at kde-runtime.nix . Currently kwallet lacks GPG support which was introduced in 4.12 .
