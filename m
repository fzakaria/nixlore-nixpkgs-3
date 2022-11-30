From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Control+letter doesn't work in terminal
Date: Wed, 30 Nov 2022 20:14:38 +0000
Message-ID: <62092.c1332687719@nixpkgs.nixlore.dev>
In-Reply-To: <62092@nixpkgs.nixlore.dev>
References: <62092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62092#issuecomment-1332687719
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use `bashInteractive`; `bash` is non-interactive.
