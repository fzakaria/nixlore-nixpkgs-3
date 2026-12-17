From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versionCheckHook: keep every element of versionCheckKeepEnvironment
Date: Thu, 17 Dec 2026 13:13:13 +0000
Message-ID: <602087.c7807074322@nixpkgs.nixlore.dev>
In-Reply-To: <602087@nixpkgs.nixlore.dev>
References: <602087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602087#issuecomment-7807074322
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. Maybe could you add `versionCheckHook` to a package that has `__structuredAttrs` enabled and that needs this change?
