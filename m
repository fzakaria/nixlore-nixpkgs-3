From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Fri, 29 Apr 2016 09:32:55 +0000
Message-ID: <14898.c215668951@nixpkgs.nixlore.dev>
In-Reply-To: <14898@nixpkgs.nixlore.dev>
References: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898#issuecomment-215668951
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to me like most of the criticism of this PR is directed at a strawman, really. No-one ever suggested removing all `*.package` attributes. This PR is about `services.dovecot2.package`, and about that attribute only. This is not supposed to set a precedent for a sweeping policy decision or anything of the like. I my point is that `services.dovecot2.package` is redundant, and I am still unaware of a compelling reason why that perception might be wrong.

Does anyone know of a concrete use-case that can be implemented by way of `services.dovecot2.package` but _not_ using the general-purpose override mechanism? If there is such a use-case, then I'd very much like to know about it! If no such use-case exists however -- which is what I believe right now --, then I don't see why we should have `services.dovecot2.package`.
