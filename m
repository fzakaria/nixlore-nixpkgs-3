From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: Fix crash
Date: Sat, 05 Sep 2015 22:17:04 +0000
Message-ID: <9668.c138003592@nixpkgs.nixlore.dev>
In-Reply-To: <9668@nixpkgs.nixlore.dev>
References: <9668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9668#issuecomment-138003592
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it, there's still some issue with gnome-keyring which prevents evolution from remembering passwords, but at least it doesn't crash.
