From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-wait: init at 0.1+2018-10-05
Date: Sat, 06 Oct 2018 07:52:28 +0000
Message-ID: <47936.c427554630@nixpkgs.nixlore.dev>
In-Reply-To: <47936@nixpkgs.nixlore.dev>
References: <47936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47936#issuecomment-427554630
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the graphical session I would prefer `systemctl --user --wait`, although it doesn't work with the current default systemd/dbus configuration.
