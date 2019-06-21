From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildbot: hash mismatch
Date: Fri, 21 Jun 2019 14:38:45 +0000
Message-ID: <63611.c504449936@nixpkgs.nixlore.dev>
In-Reply-To: <63611@nixpkgs.nixlore.dev>
References: <63611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63611#issuecomment-504449936
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I confused grey "x" (propagated build failure) with red "x" (cancelled build). Also missed the culprit: https://github.com/NixOS/nixpkgs/commit/038794dd731409aac1a7a066ea7d1e4f09f8f9cb
