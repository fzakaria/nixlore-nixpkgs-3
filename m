From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Fri, 03 Mar 2017 13:29:36 +0000
Message-ID: <14874.c283952733@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-283952733
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can't really explain the 404. It could be a cached response from Cloudfront. However, BinaryCacheStore uploads the `.nar.xz` *before* the `.narinfo`, so I can't see how somebody could have requested that `.nar.xz` earlier. I can dig in the Cloudfront logs...
