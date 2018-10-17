From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Replace overridePythonAttrs with overrideArgs, add for Rust and Go as well
Date: Wed, 17 Oct 2018 15:07:41 +0000
Message-ID: <46842.c430666868@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842#issuecomment-430666868
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that would be a good idea, especially since I've already needed `overrideGoAttrs` (#47425). `overrideArgs` isn't a very clear name – I'd expect that to do what `override` does now, but maybe there isn't a better one. I'll have a go at implementing it anyway, converting what already exists, and we could change the name if we think of a better one.
