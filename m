From: "TMVector" <TMVector@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: srcOnly does not pass through
Date: Fri, 05 Jun 2020 08:56:22 +0000
Message-ID: <31152.c639351501@nixpkgs.nixlore.dev>
In-Reply-To: <31152@nixpkgs.nixlore.dev>
References: <31152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31152#issuecomment-639351501
X-GitHub-Login: TMVector
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue. The most correct fix would probably be to explicitly look for attributes related to the source (like `sourceRoot`) and add them to the derivation. This should be fairly quick so I should do this really 🙄
