From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 21:18:52 +0000
Message-ID: <65017.c512991659@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512991659
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably can be solved by setting the priority? Though I would rather use `hardware.opengl.package` once I make sure about the `s3tcSupport` option.
