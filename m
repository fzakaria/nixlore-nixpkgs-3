From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Fri, 29 Apr 2016 19:29:53 +0000
Message-ID: <14898.c215855746@nixpkgs.nixlore.dev>
In-Reply-To: <14898@nixpkgs.nixlore.dev>
References: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898#issuecomment-215855746
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears to me like most of the criticism of this PR is directed at a strawman, really. No-one ever suggested removing all *.package attributes. This PR is about services.dovecot2.package, and about that attribute only.

Why should the dovecot service act differently and not be consistent with other NixOS services that provide such functionality?
