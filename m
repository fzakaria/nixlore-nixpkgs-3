From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlistore: remove reference to go
Date: Tue, 09 May 2017 14:10:35 +0000
Message-ID: <25346.c300176715@nixpkgs.nixlore.dev>
In-Reply-To: <25346@nixpkgs.nixlore.dev>
References: <25346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25346#issuecomment-300176715
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a cursory attempt at using buildGoPackage, which failed. I'm not familiar with the go ecosystem at all, so I don't really know how to fix it. If this PR should just be closed pending a version that uses buildGoPackage I'm fine with that, or it could be merged as is, I don't mind.
