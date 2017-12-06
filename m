From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (pass): Add tomb plugin
Date: Wed, 06 Dec 2017 13:52:05 +0000
Message-ID: <29307.c349645675@nixpkgs.nixlore.dev>
In-Reply-To: <29307@nixpkgs.nixlore.dev>
References: <29307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29307#issuecomment-349645675
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the tomb plugin optional using  ``tombPluginSupport`` option.
Can be enabled using: ``pass.override { tombPluginSupport = true; }``
