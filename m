From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add module to support it as default shell
Date: Sat, 26 Dec 2015 15:12:07 +0000
Message-ID: <11945.c167332689@nixpkgs.nixlore.dev>
In-Reply-To: <11945@nixpkgs.nixlore.dev>
References: <11945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11945#issuecomment-167332689
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the `status` fixes won't be accepted upstream (https://github.com/fish-shell/fish-shell/pull/2636). It can understand their reasoning, but it still sucks from a NixOS perspective; updating fish is not going to be a trivial task.
