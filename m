From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Now builds on darwin
Date: Thu, 09 Jun 2016 10:28:25 +0000
Message-ID: <16078.c224857396@nixpkgs.nixlore.dev>
In-Reply-To: <16078@nixpkgs.nixlore.dev>
References: <16078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16078#issuecomment-224857396
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis failed with "Cannot write: No space left on device". Any ideas on how to fix it? Travis OS X builds also failed because of "mount: /run: unknown special file or file system.", which might be unrelated.
