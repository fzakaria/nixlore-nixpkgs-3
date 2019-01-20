From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump django-contrib, django-hijack, django-hijack-admin
Date: Sun, 20 Jan 2019 13:07:18 +0000
Message-ID: <54328.c455865121@nixpkgs.nixlore.dev>
In-Reply-To: <54328@nixpkgs.nixlore.dev>
References: <54328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54328#issuecomment-455865121
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think - should these packages be using a custom `installCheckPhase` rather than `checkPhase` seeing as they're expecting the package to already be installed?
