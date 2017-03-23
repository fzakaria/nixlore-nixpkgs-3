From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Thu, 23 Mar 2017 16:55:39 +0000
Message-ID: <24197.c288786435@nixpkgs.nixlore.dev>
In-Reply-To: <24197@nixpkgs.nixlore.dev>
References: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197#issuecomment-288786435
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried fixing it but then ran into an issue with patchelf not existing on Darwin (which is true) and haven't delved any further.
