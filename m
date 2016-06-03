From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging firefox extensions
Date: Fri, 03 Jun 2016 14:25:10 +0000
Message-ID: <15959.c223593057@nixpkgs.nixlore.dev>
In-Reply-To: <15959@nixpkgs.nixlore.dev>
References: <15959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15959#issuecomment-223593057
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate, the idea is that you create a suitable directory hierarchy, copying in extension data + firefox as necessary. I also wanted to be able to put in `prefs.js`, too, for a fully customized deployment.
