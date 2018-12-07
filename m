From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8821a: init at 5.1.5
Date: Fri, 07 Dec 2018 18:01:54 +0000
Message-ID: <51018.c445314928@nixpkgs.nixlore.dev>
In-Reply-To: <51018@nixpkgs.nixlore.dev>
References: <51018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51018#issuecomment-445314928
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess there's an argument to be made to add a make flag `CONFIG_RTL8812A=n`, so the resulting module is named "8821a" instead of "8812a" and so doesn't conflict with the better suited driver for this chipset.

What would the argument _against_ this be?
