From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Wed, 11 Jul 2018 22:06:14 +0000
Message-ID: <41908.c404325655@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-404325655
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh in my case I found this because I wanted to interact with a docker registry with skopeo from my Mac 😄and of course skopeo doesn't work on macOS without this PR
