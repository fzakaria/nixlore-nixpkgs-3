From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 12:39:40 +0000
Message-ID: <596488.c8185765626@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8185765626
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229123940.43EX3V4EAs80MffVfMSxfZWu3oT1AYqH2LwWoexSH9Y@z>

> One of my rationale to keep the versions/packages independent is that a fex update for Linux can't break Wine, e.g. in FEX 26.12 crashed Wine on macOS (https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7591685578) until https://github.com/FEX-Emu/FEX/pull/6230

This seems kind of backwards to me. Surely we just treat it like any other package update, where if it works we update, and if it's not we don't (or patch it)? Why do we need two fex's in nixpkgs, that's my main concern.
