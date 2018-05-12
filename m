From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix failing NixOS tests
Date: Sat, 12 May 2018 02:26:32 +0000
Message-ID: <40257.c388523725@nixpkgs.nixlore.dev>
In-Reply-To: <40257@nixpkgs.nixlore.dev>
References: <40257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40257#issuecomment-388523725
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's related to presence or absence of an RTC - it's simply a matter of HA not being able to process its events fast enough if the hardware is either under-powered or over-loaded (which I guess is technically the same thing).
