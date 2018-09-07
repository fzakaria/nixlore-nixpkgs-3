From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geant4 overhaul
Date: Fri, 07 Sep 2018 15:31:24 +0000
Message-ID: <46019.c419477151@nixpkgs.nixlore.dev>
In-Reply-To: <46019@nixpkgs.nixlore.dev>
References: <46019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46019#issuecomment-419477151
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes LGTM. But I would limit to `platforms.linux` as it doesn't look like this will build for Darwin (and I cannot find any evidence it ever did). 

What's the difference between this and your previous  #40618 ?
