From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nat-traverse: init at 0.7
Date: Sun, 05 Nov 2017 18:12:48 +0000
Message-ID: <30898.r74289189@nixpkgs.nixlore.dev>
In-Reply-To: <30898@nixpkgs.nixlore.dev>
References: <30898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30898#pullrequestreview-74289189
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@iblech Please see my changes. When `perl` is a build input, the fixup phase will replace `#!/usr/bin/env perl` with an absolute path to perl.

Reviewed-by: orivej <orivej@users.noreply.github.com>
