From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Mon, 23 May 2016 06:55:20 +0000
Message-ID: <15361.c220900782@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-220900782
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blueberry: So what caused the issue in the first place? And was the fix simply `sudo chown -P transmission:transmission /var/lib/transmission`? You said it broke for a while after that chown, you had to do nixos-rebuild + another chown to fix it?
