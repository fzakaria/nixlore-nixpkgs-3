From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vault: add ui
Date: Thu, 21 Mar 2019 12:11:02 +0000
Message-ID: <42614.c475205260@nixpkgs.nixlore.dev>
In-Reply-To: <42614@nixpkgs.nixlore.dev>
References: <42614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42614#issuecomment-475205260
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a solution in that PR that works, but we decided not to merge it into nixpkgs  because the yarn dependencies would add too much 'bloat' to nixpkgs. 

I wonder how we should handle this in the future, as more and more projects seem to bundle a JS web-ui these days, and building those with a fixed set of npm packages in nixpkgs is basically impossible.  

Does the code in #49082 answer your question @bricewge  because in that case we can close this.
