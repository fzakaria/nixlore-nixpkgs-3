From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyproxy: init at 1.8.4
Date: Thu, 02 Aug 2018 14:11:46 +0000
Message-ID: <44342.c409940267@nixpkgs.nixlore.dev>
In-Reply-To: <44342@nixpkgs.nixlore.dev>
References: <44342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44342#issuecomment-409940267
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, LGTM now.

> Managed to reproduce by turning off my internet connection:

That's one reason to enable sandboxed builds on your local machine. The sandbox denies network access, so you would have caught this error right away.
