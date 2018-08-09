From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: patch wrong st-0.7 terminfo
Date: Thu, 09 Aug 2018 15:47:40 +0000
Message-ID: <44811.c411804641@nixpkgs.nixlore.dev>
In-Reply-To: <44811@nixpkgs.nixlore.dev>
References: <44811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44811#issuecomment-411804641
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You lost me. So you suggest to update ncurses to some weekly unreleased version?

Shipping terminfo db separately should be good in my opinion. Shouldn't it be a runtime dependency only always? Why should it be needed for building?
