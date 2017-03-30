From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeon-profile: init at 20161221
Date: Thu, 30 Mar 2017 15:14:35 +0000
Message-ID: <24359.c290442835@nixpkgs.nixlore.dev>
In-Reply-To: <24359@nixpkgs.nixlore.dev>
References: <24359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24359#issuecomment-290442835
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package is not built from source, is that correct?

No, it's actually built from source but the binary must be manually installed once built.

> To override a phase like this, the first line must be runHook preInstall and the last line must be runHook postInstall.

Thanks: I moved the commands into postInstall
