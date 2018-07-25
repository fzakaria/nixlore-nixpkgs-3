From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyserial: fix build on Darwin
Date: Wed, 25 Jul 2018 18:14:30 +0000
Message-ID: <44073.c407847204@nixpkgs.nixlore.dev>
In-Reply-To: <44073@nixpkgs.nixlore.dev>
References: <44073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44073#issuecomment-407847204
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the doInstallCheck thing was probably a mistake. I thought that the failing tests were install checks. Does pyserial still build if you remove it?
