From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add django-hijack and dependencies
Date: Tue, 01 Mar 2016 14:53:06 +0000
Message-ID: <12820.c190754610@nixpkgs.nixlore.dev>
In-Reply-To: <12820@nixpkgs.nixlore.dev>
References: <12820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12820#issuecomment-190754610
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm @FRidh the reason I did the `makeOverridable` has come back to me - how else is one supposed to have a package which by default depends on, say, `django_1_5`, but is overridable to depend on a different django? We wouldn't want all django packages by default depending on `django_1_5`
