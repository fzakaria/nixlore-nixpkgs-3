From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uhttpd vulnerable to HTTP request smuggling via case-sensitive Transfer-Encoding matching
Date: Sun, 20 Dec 2026 13:22:02 +0000
Message-ID: <581361.c7887463958@nixpkgs.nixlore.dev>
In-Reply-To: <581361@nixpkgs.nixlore.dev>
References: <581361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581361#issuecomment-7887463958
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/581422 and https://github.com/NixOS/nixpkgs/pull/581546.
