From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-ssh: init at 0.48.0
Date: Wed, 25 Dec 2019 07:47:07 +0000
Message-ID: <76202.c568859146@nixpkgs.nixlore.dev>
In-Reply-To: <76202@nixpkgs.nixlore.dev>
References: <76202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76202#issuecomment-568859146
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Mic92, apologies but this pull request has a mistake--I neglected to escape the `${` so trigger template javascript. My latest https://github.com/tbenst/nixpkgs/tree/remote-ssh has the fix (including one for useLocalExtensions as well) and is fully functional. Sorry for the hassle
