From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Linux API headers to those of the default NixOS kernel
Date: Mon, 16 May 2016 11:23:29 +0000
Message-ID: <15449.c219403731@nixpkgs.nixlore.dev>
In-Reply-To: <15449@nixpkgs.nixlore.dev>
References: <15449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15449#issuecomment-219403731
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To answer the previous questions, yes programs will crash when using kernel
features that are unsupported if they are not employing some form of
runtime detection.

On Mon, May 16, 2016, 1:16 AM Vladimír Čunát notifications@github.com
wrote:

> Merged #15449 https://github.com/NixOS/nixpkgs/pull/15449.
> 
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/15449#event-661345798
