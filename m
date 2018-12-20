From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfmod module
Date: Thu, 20 Dec 2018 08:00:48 +0000
Message-ID: <52484.c448907456@nixpkgs.nixlore.dev>
In-Reply-To: <52484@nixpkgs.nixlore.dev>
References: <52484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52484#issuecomment-448907456
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re mono version, maybe let's just drop the override and go with the 'default' mono version since it's probably supported?

The fewer overrides, the fewer versions of mono users need to download (and we need to maintain).
