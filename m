From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax-utils: Out of bounds read fix
Date: Wed, 22 Mar 2017 15:57:55 +0000
Message-ID: <24186.c288446498@nixpkgs.nixlore.dev>
In-Reply-To: <24186@nixpkgs.nixlore.dev>
References: <24186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24186#issuecomment-288446498
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context: these tools are typically used to check for build QA issues, so you're supposed to be feeding it output from your local tool chain, not random stuff from untrusted sources.
