From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: init at 2.4.3
Date: Fri, 01 May 2020 17:40:35 +0000
Message-ID: <86411.c622487161@nixpkgs.nixlore.dev>
In-Reply-To: <86411@nixpkgs.nixlore.dev>
References: <86411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86411#issuecomment-622487161
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just double checking.

We don't differentiate os versions, that would mean we'd have to build everything separately for each supported version. For most things we ensure builds don't use symbols that are not available on all supported versions, but frameworks are impure which means this can happen.
