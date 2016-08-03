From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Wed, 03 Aug 2016 14:41:41 +0000
Message-ID: <17460.c237256700@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237256700
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz possibly. For my own edification I'd like to know why the PaX violation occurs, but more importantly I'd like confirmation that `--disable-setuid-sandbox` really makes you no worse off than you already are when using Nixpkgs chromium.
