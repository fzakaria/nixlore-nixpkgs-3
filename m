From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diary: init at 0.3
Date: Wed, 21 Jun 2017 20:52:32 +0000
Message-ID: <25783.c310201684@nixpkgs.nixlore.dev>
In-Reply-To: <25783@nixpkgs.nixlore.dev>
References: <25783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25783#issuecomment-310201684
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer you want `preInstall` instead of `preInstalledPhase`
