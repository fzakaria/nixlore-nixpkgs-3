From: "Valkryst" <Valkryst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] KSystemLog crashes when launched from menu
Date: Sat, 04 Oct 2025 19:33:41 +0000
Message-ID: <80711.c3368495184@nixpkgs.nixlore.dev>
In-Reply-To: <80711@nixpkgs.nixlore.dev>
References: <80711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80711#issuecomment-3368495184
X-GitHub-Login: Valkryst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that this issue still exists, but only when launching KSystemLog from the start menu. When starting it from the start menu, I see the same logs as @Blezz-tech.

I've re-tried it a second time with `kde-cli-tools` installed, and a third time with `kdesu` installed. The issue persisted.

Interestingly, I _can_ launch it manually from the CLI with `ksystemlog`. In that case, I see three messages before it launches:

```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
log_ksystemlog: Log manager is not yet initialized
```
