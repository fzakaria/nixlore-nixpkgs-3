From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some light mysql service enhancements
Date: Tue, 04 Oct 2016 16:40:48 +0000
Message-ID: <19210.c251442987@nixpkgs.nixlore.dev>
In-Reply-To: <19210@nixpkgs.nixlore.dev>
References: <19210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19210#issuecomment-251442987
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the `preStart` change, though I still think allowing changing users without ensuring consistency makes for a poor interface.
