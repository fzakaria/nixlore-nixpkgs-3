From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Thu, 02 Aug 2018 10:10:43 +0000
Message-ID: <35443.c409877248@nixpkgs.nixlore.dev>
In-Reply-To: <35443@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#issuecomment-409877248
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The type for virtualHosts was introduced in this PR, in the following commit:

Ah, right! You were talking about type, not an option.

Indeed, if you experience backwards incompatible changes, you should make issues/PRs. But please, show exceprt of original config, so issue is reproducible.

> By the way, is there any kid of policy document that describes what should be backported?

There probably is one. The rule of thumb is "backport only security patches" and internal bug fixes, no package/modules featureful updates. In rare cases, maintainers way lobby some non-security stuff when they have time and need.
