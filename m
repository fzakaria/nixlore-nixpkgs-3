From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keras broken with commit aaf4d12
Date: Tue, 31 Jul 2018 21:17:24 +0000
Message-ID: <44274.c409370926@nixpkgs.nixlore.dev>
In-Reply-To: <44274@nixpkgs.nixlore.dev>
References: <44274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44274#issuecomment-409370926
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do semi-automatic batch upgrades to the Python packages because not all of them are well maintained. This also means we cannot fix all breakage that occurs during these batch upgrades, however we try to fix as much as possible.
If you have the time, please package the new dependency and make a pull request.
