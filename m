From: "nloomans" <nloomans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hakuneko: 1.4.2 -> 5.0.8
Date: Mon, 13 Jan 2020 18:28:52 +0000
Message-ID: <77552.c573803825@nixpkgs.nixlore.dev>
In-Reply-To: <77552@nixpkgs.nixlore.dev>
References: <77552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77552#issuecomment-573803825
X-GitHub-Login: nloomans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Thanks for the feedback! I resolved your issues and added `i686-linux` support because upstream supports it. I couldn't directly test it but it will likely work and ofborg should detect it if there are any errors in the derivation itself.
