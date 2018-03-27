From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {erlang,elixir}/generic-builder: /bin/sh fixes
Date: Tue, 27 Mar 2018 22:13:01 +0000
Message-ID: <37946.c376693165@nixpkgs.nixlore.dev>
In-Reply-To: <37946@nixpkgs.nixlore.dev>
References: <37946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37946#issuecomment-376693165
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there still are hydra builders with the crap /bin/sh, the right thing is to complain more to get the hydra fixed.

Otherwise this is still broken on 17.09 for instance.
