From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Thu, 18 Oct 2018 01:17:24 +0000
Message-ID: <25311.c430842235@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-430842235
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) If I understand correctly, this is currently blocked on the race condition issue for https://github.com/NixOS/nixpkgs/commit/e6bcff4d53ed3d2b4c65bb55368d69c6488530d2 being solved… but now, it looks like KDE4 support has been dropped. Is it still necessary to block this on a race condition that no one can exhibit, and maybe no longer exists?
