From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: fix build
Date: Tue, 30 Oct 2018 19:46:45 +0000
Message-ID: <49484.c434443278@nixpkgs.nixlore.dev>
In-Reply-To: <49484@nixpkgs.nixlore.dev>
References: <49484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49484#issuecomment-434443278
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unlikely it needs to be added to `propagatedBuildInputs`. Typically it's only a test dependency, and thus `checkInputs` is where it would be.
