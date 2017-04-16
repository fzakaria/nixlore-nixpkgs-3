From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: do not hardcode the location of ca-certificates.crt
Date: Sun, 16 Apr 2017 00:37:29 +0000
Message-ID: <24911.c294326021@nixpkgs.nixlore.dev>
In-Reply-To: <24911@nixpkgs.nixlore.dev>
References: <24911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24911#issuecomment-294326021
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there are a few instances of linux packages hardcoded to NixOS assumptions that make it pretty annoying to run nixpkgs on another linux distro (or on Darwin, for that matter).
