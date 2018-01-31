From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package: update vdirsyncer to account for the new rust dependancy
Date: Wed, 31 Jan 2018 09:07:33 +0000
Message-ID: <33050.c361868452@nixpkgs.nixlore.dev>
In-Reply-To: <33050@nixpkgs.nixlore.dev>
References: <33050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33050#issuecomment-361868452
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on this, it appears to be that our rust build is using an outdated version of the jobserver crate which had this bug.
