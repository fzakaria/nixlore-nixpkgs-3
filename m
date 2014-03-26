From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wrap k3b with PATH to required tools
Date: Wed, 26 Mar 2014 20:59:45 +0000
Message-ID: <2039.c38738849@nixpkgs.nixlore.dev>
In-Reply-To: <2039@nixpkgs.nixlore.dev>
References: <2039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2039#issuecomment-38738849
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Is there a way to include the setuid wrappers in PATH? I'm just thinking of user experience here: I was very unpleasantly surprised the first time I opened k3b and it started complaining about missing programs.
