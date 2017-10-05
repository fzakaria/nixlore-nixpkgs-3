From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: fix Ruby and libffi libraries on Darwin
Date: Thu, 05 Oct 2017 21:06:12 +0000
Message-ID: <30094.c334592108@nixpkgs.nixlore.dev>
In-Reply-To: <30094@nixpkgs.nixlore.dev>
References: <30094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30094#issuecomment-334592108
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch seems to do the opposite of what you say: it moves Linux-only binary replacements into the section that applies to all platforms.
