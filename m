From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sat, 10 Oct 2020 09:58:36 +0000
Message-ID: <85550.c706523240@nixpkgs.nixlore.dev>
In-Reply-To: <85550@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#issuecomment-706523240
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem and updated the MR. This also now uses the latest version of `forked-daapd`, which allows to specify ports for airplay and can thus run with the firewall enabled.
