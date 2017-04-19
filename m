From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh option 'interactiveShellInit' not respecting set value
Date: Wed, 19 Apr 2017 22:41:38 +0000
Message-ID: <24963.c295477403@nixpkgs.nixlore.dev>
In-Reply-To: <24963@nixpkgs.nixlore.dev>
References: <24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24963#issuecomment-295477403
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Excellent! That did it! `environment.interactiveShellInit` works.
