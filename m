From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] [WIP] Update Azure sdk
Date: Tue, 16 Jul 2019 18:42:04 +0000
Message-ID: <63612.c511937442@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612#issuecomment-511937442
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer please write a function to perform `overridePythonAttrs` instead. That way we can guarantee that overriding will still work. Downside is that your overrides take precedence over what is in the original expression.

Has upstream considered fixing their namespace packages?
