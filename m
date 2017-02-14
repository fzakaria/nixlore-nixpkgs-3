From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser does not find tor executable
Date: Tue, 14 Feb 2017 14:46:42 +0000
Message-ID: <22781.c279726528@nixpkgs.nixlore.dev>
In-Reply-To: <22781@nixpkgs.nixlore.dev>
References: <22781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22781#issuecomment-279726528
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this. 

Could you try again with a clean profile? The path to the tor executable is written into the profile directory, but may become invalid if torbrowser is updated.
