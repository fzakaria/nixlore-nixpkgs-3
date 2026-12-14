From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: disallow LLMs for translations of prose
Date: Mon, 14 Dec 2026 18:03:46 +0000
Message-ID: <599954.rc4917762556@nixpkgs.nixlore.dev>
In-Reply-To: <599954.rc4872949241@nixpkgs.nixlore.dev>
References: <599954@nixpkgs.nixlore.dev> <599954.rc4872949241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954#discussion_r4917762556
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md

You can also write your own English, then have your LLM translate that back into your native language and then confirm whether the translation matches your intent. If it doesn't, adjust the English original, until the translation keeps your intent.

If you trust the automatic translation, then you would trust that process, too. But you won't *force* the consumer to also need to trust the process / the LLM. The consumer can still make their own decision on how to interpret the original English.

This also has another huge advantage: The interpretation of the English text also heavily depends on *context*. Or in other words: If a native speaker writes something up very well, then I, as the reader, will assume that they master the language and interpret the fine details between the lines as well. However, when I read a text that is clearly written by someone who does *not* master the language, yet, then I will most likely read it differently, especially on the details. This is entirely lost, when I receive only a pre-interpreted writeup by an LLM...
