From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Fri, 13 Jan 2017 17:34:04 +0000
Message-ID: <21415.c272497761@nixpkgs.nixlore.dev>
In-Reply-To: <21415@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#issuecomment-272497761
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy should be all done. I can't figure out what the hell is causing the travis error. There is no `freebsd` variable on the line given in my branch or master.

EDIT: nevermind, a different PR (https://github.com/NixOS/nixpkgs/pull/21858) since I last fetched. Other PR is causing the problem all by itself. let me deal with that.
