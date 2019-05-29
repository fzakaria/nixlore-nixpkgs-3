From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.58.2 -> 0.9.60
Date: Wed, 29 May 2019 09:18:47 +0000
Message-ID: <62186.c496856187@nixpkgs.nixlore.dev>
In-Reply-To: <62186@nixpkgs.nixlore.dev>
References: <62186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62186#issuecomment-496856187
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut Unfortunately, firejail needs setuid-root for multiple things it wants to do, and it doesn't provide rootless mode (which is a bit unfortunate). So I think what you observe isn't a regression.
