From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor another ~100 package from python-packages.nix -> python-modules
Date: Wed, 24 Oct 2018 16:34:37 +0000
Message-ID: <48633.c432732045@nixpkgs.nixlore.dev>
In-Reply-To: <48633@nixpkgs.nixlore.dev>
References: <48633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48633#issuecomment-432732045
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm what `fetch...` does it work with? In some cases packages released through `pypi` do not contain tests which make upgrades more dangerous (not knowing if something breaks). Makes me want to favor `fetchFromGitHub`, `fetchFromGitLab`, etc. What are your thoughts?
