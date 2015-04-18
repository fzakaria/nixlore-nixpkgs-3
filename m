From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add jaaa: JACK and ALSA Audio Analyser
Date: Sat, 18 Apr 2015 10:26:36 +0000
Message-ID: <7436.c94152265@nixpkgs.nixlore.dev>
In-Reply-To: <7436@nixpkgs.nixlore.dev>
References: <7436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7436#issuecomment-94152265
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error looks familiar, I guess you need to patch the Makefile so that it doesn't use lib64 on 64 bit machines.
