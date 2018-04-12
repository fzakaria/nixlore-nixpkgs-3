From: "aidabeorn" <aidabeorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mopidy-mpris
Date: Thu, 12 Apr 2018 13:50:38 +0000
Message-ID: <38842.c380812014@nixpkgs.nixlore.dev>
In-Reply-To: <38842@nixpkgs.nixlore.dev>
References: <38842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38842#issuecomment-380812014
X-GitHub-Login: aidabeorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the changes you said here, but once I ran `nix-build -A mopidy-mpris`, it started pulling in rust, any idea why that would happen?

current, uncommited state: 
https://gist.github.com/thorerik/767ffc9f744cbbe46d690ff18c7f85ad
