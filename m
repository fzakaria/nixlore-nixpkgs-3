From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Sun, 21 Feb 2016 04:25:32 +0000
Message-ID: <1083.c186738471@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-186738471
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks fine to me; the code is a big blob with no documentation, and this is a minimal change for an edge case. I would submit it as a PR to the main systemd repository, to see if Lennart has an opinion on whether /etc/systemd/system can be a symlink.
