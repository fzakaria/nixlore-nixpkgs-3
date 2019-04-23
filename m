From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's not clear how to enable core dumps
Date: Tue, 23 Apr 2019 21:39:21 +0000
Message-ID: <60088.c485985002@nixpkgs.nixlore.dev>
In-Reply-To: <60088@nixpkgs.nixlore.dev>
References: <60088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60088#issuecomment-485985002
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option was always sufficient for me. Did you try to run `coredumpctl` with sudo if the crashing process is not your own?
