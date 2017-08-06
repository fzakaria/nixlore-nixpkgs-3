From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: 0.8.9 -> 0.9.4
Date: Sun, 06 Aug 2017 20:01:57 +0000
Message-ID: <27989.c320529006@nixpkgs.nixlore.dev>
In-Reply-To: <27989@nixpkgs.nixlore.dev>
References: <27989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27989#issuecomment-320529006
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind - python3Packages.jsonnet was already broken.  The `_jsonnet.c` wrapper needs to be updated for python 3 compatibility upstream.
