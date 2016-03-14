From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: mark as broken
Date: Mon, 14 Mar 2016 10:03:06 +0000
Message-ID: <13900.c196234223@nixpkgs.nixlore.dev>
In-Reply-To: <13900@nixpkgs.nixlore.dev>
References: <13900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13900#issuecomment-196234223
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Throwing a guess: it works with chroots off but fails if they're enabled (because xsltproc might connect to the Internet to download XSL stylesheets etc.).
