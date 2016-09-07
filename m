From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: Increase startup timeout
Date: Wed, 07 Sep 2016 11:29:43 +0000
Message-ID: <18377.c245252735@nixpkgs.nixlore.dev>
In-Reply-To: <18377@nixpkgs.nixlore.dev>
References: <18377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18377#issuecomment-245252735
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra this timeout-increase was not (yet) merged anywhere. It only gave an idea for debugging.

I think the container-startup-timeout should be configurable, it might be there are use-cases where the services inside the container take longer to start, then its not nice to kill the container after a minute.
