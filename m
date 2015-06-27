From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdp: 0.93 -> 1.0.0
Date: Sat, 27 Jun 2015 17:44:17 +0000
Message-ID: <8529.c116108138@nixpkgs.nixlore.dev>
In-Reply-To: <8529@nixpkgs.nixlore.dev>
References: <8529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8529#issuecomment-116108138
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW: I also moved from `fetchFromGithub` to `fetchurl` as we have a version variable we can use in the URL, so future updates are much simpler then!
