From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache httpd NixOS module can no longer serve up content from the store
Date: Thu, 05 Jan 2017 21:42:23 +0000
Message-ID: <21684.c270765892@nixpkgs.nixlore.dev>
In-Reply-To: <21684@nixpkgs.nixlore.dev>
References: <21684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21684#issuecomment-270765892
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess this isn't a real bug and I can close it, but I still don't see why it should need to `mkdir -p` that directory. It should just check that it exists and complain if not?
