From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ptask: /build/ptask-1.0.0/src/tw.c:166: undefined reference to `is_error'
Date: Wed, 15 Aug 2018 05:59:51 +0000
Message-ID: <45049.c413101915@nixpkgs.nixlore.dev>
In-Reply-To: <45049@nixpkgs.nixlore.dev>
References: <45049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45049#issuecomment-413101915
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause seems to be https://github.com/json-c/json-c/issues/304 Pull request is coming.
