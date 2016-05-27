From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding checks for linking
Date: Fri, 27 May 2016 00:10:09 +0000
Message-ID: <15720.c222028866@nixpkgs.nixlore.dev>
In-Reply-To: <15720@nixpkgs.nixlore.dev>
References: <15720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15720#issuecomment-222028866
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding ldd -- see https://github.com/NixOS/nixpkgs/commit/5471eed63ce770491a93f5c07543ba4ba818a90e#commitcomment-16858447. tl;dr: this is considered fragile and wouldn't work for, for example, cross-compilation. I've tried another approach in https://github.com/NixOS/nixpkgs/pull/14379 and intend to continue working on it some day.
