From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsnes buffer overflow
Date: Fri, 07 Oct 2016 22:20:41 +0000
Message-ID: <19343.c252374849@nixpkgs.nixlore.dev>
In-Reply-To: <19343@nixpkgs.nixlore.dev>
References: <19343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19343#issuecomment-252374849
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try rebuilding with `hardeningDisable = [ "fortify" ]`?
