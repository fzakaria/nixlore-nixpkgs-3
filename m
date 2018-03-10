From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kore: fix build with gcc7
Date: Sat, 10 Mar 2018 18:09:13 +0000
Message-ID: <36763.c372051019@nixpkgs.nixlore.dev>
In-Reply-To: <36763@nixpkgs.nixlore.dev>
References: <36763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36763#issuecomment-372051019
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @xeji,

A new feature I'm experimenting with! The goal is that instead of saying "Build failed! (but because it isn't supported by darwin...)" it'll just say "Build wasn't even attempted because it isn't supported by darwin :)"

Can you think of a way to clarify the wording? Note I've already dropped the "skipped" section if none were skipped.
