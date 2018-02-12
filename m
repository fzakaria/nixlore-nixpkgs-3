From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gpsbabel: Fix build with qt59
Date: Mon, 12 Feb 2018 21:25:17 +0000
Message-ID: <33836.c365067139@nixpkgs.nixlore.dev>
In-Reply-To: <33836@nixpkgs.nixlore.dev>
References: <33836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33836#issuecomment-365067139
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried applying these precision patches but they seem to rely on other commits. So I tried building gpsbabel master, which resulted in similar (but different) precision errors.

I also tried building with Qt 5.9 without any luck :-(

@GrahamcOfBorg build gpsbabel
