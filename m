From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to enable the fwupd-service after upgrade to 1.0.4
Date: Sun, 18 Feb 2018 22:59:40 +0000
Message-ID: <35072.c366556092@nixpkgs.nixlore.dev>
In-Reply-To: <35072@nixpkgs.nixlore.dev>
References: <35072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35072#issuecomment-366556092
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the timeout seems to had been caused by `umockdev` 0.8.13.

I was able to reproduce your failure when building with sandboxing disabled and the fwupd service not running. **Edit:** Opened an issue https://github.com/hughsie/fwupd/issues/409
