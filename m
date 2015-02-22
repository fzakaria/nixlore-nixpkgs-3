From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] U9fs
Date: Sun, 22 Feb 2015 20:57:37 +0000
Message-ID: <6518.c75457435@nixpkgs.nixlore.dev>
In-Reply-To: <6518@nixpkgs.nixlore.dev>
References: <6518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6518#issuecomment-75457435
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rickynils Serving multiple roots would be I interesting, I don't think I'd use it but I'm not against it.

And yes, when I say client I mean I can mount a 9p server on NixOS client without any client configuration.

The different between u9fs and diod is that u9fs supports Plan 9 clients and diod does not, and diod is more complicated.
