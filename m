From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] accountsservice: refactor package and service
Date: Thu, 02 Jun 2016 21:40:17 +0000
Message-ID: <15893.c223431099@nixpkgs.nixlore.dev>
In-Reply-To: <15893@nixpkgs.nixlore.dev>
References: <15893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15893#issuecomment-223431099
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense for NixOS and looks like a clear improvement, but it always makes me a little sad to see a package effectively become NixOS only. Then again, if it used hard-coded FHS paths, it probably didn't really work very well at all to begin with ...
