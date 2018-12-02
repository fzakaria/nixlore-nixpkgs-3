From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services: Switch to Type=exec wherever possible with systemd 240
Date: Sun, 02 Dec 2018 09:38:09 +0000
Message-ID: <51332.c443494210@nixpkgs.nixlore.dev>
In-Reply-To: <51332@nixpkgs.nixlore.dev>
References: <51332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51332#issuecomment-443494210
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Type=exec` doesn't seem useful for nix-generated services. What kind of issues have you encountered that would benefit from it?
