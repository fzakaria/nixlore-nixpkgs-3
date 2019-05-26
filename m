From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fprintd` fails to start if `/var/lib/fprint` doesn't exist
Date: Sun, 26 May 2019 12:43:22 +0000
Message-ID: <62082.c495996830@nixpkgs.nixlore.dev>
In-Reply-To: <62082@nixpkgs.nixlore.dev>
References: <62082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62082#issuecomment-495996830
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we need to add something to the systemd service to ensure this is created?
