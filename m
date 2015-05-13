From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 12:53:41 +0000
Message-ID: <7830.c101653693@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830#issuecomment-101653693
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that assumption useful anymore? without something that automatically propagates like assert or throw, we simply can't get the right behavior here.
