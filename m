From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] correction on Guake i18n : guake use C locales (not gettext directly)
Date: Tue, 28 Jan 2020 21:02:30 +0000
Message-ID: <78488.c579454255@nixpkgs.nixlore.dev>
In-Reply-To: <78488@nixpkgs.nixlore.dev>
References: <78488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78488#issuecomment-579454255
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please describe the problem this is supposed to fix? The current consensus is that `LOCALE_ARCHIVE` is supposed to be set impurely by the environment (e. g. NixOS) unless other locales than `C.utf-8` is explicitly needed.

I am also not sure what the CHARSET environment variable is supposed to do but passing language code to it feels weird.
