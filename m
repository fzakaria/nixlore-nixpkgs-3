From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Mon, 14 Dec 2026 09:59:34 +0000
Message-ID: <577286.c7694675399@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-7694675399
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  sable legacy has been unmaintained, so I think it should be dropped. `sable` package should just become `sable-next`.

As was previously discussed here, the `sable` package cannot just become `sable-next` in place, there is no migration path (anymore). This would log people out of their sessions without warning, possibly causing them to lose access to their chats.

The old package should probably be marked insecure, but not dropped, IMO.
