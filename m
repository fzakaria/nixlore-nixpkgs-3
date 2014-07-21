From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos default channel: use http instead of https
Date: Mon, 21 Jul 2014 18:26:57 +0000
Message-ID: <2688.c49645132@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688#issuecomment-49645132
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The redirect to http is kind of an unintended side effect. The reason for the redirect was to serve ISOs via CloudFront. But we don't really need that for the channel nixexprs.tar.bz2. I can probably make the redirect only do the ISOs.
