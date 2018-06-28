From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison2: Fix Darwin runtime crash
Date: Thu, 28 Jun 2018 12:39:50 +0000
Message-ID: <42722.c401020536@nixpkgs.nixlore.dev>
In-Reply-To: <42722@nixpkgs.nixlore.dev>
References: <42722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42722#issuecomment-401020536
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After seeing this, noticed we should probably be using 2.7.1: https://github.com/NixOS/nixpkgs/pull/42726 although I don't see anything at a glance that would suggest it helps with this, but thought I'd mention since a bit related :).
