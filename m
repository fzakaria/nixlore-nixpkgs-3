From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Wed, 02 Oct 2019 15:43:59 +0000
Message-ID: <64922.c537554307@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-537554307
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing you could do is set the `SYSTEMD_LOG_LEVEL=debug` environment variable on the timesyncd setvice. (I might have made a typo of the env var. Im on mobile).  It will then log more and journald will have code line information for each log entry. This might help seeing what's going wrong if systemd logs sufficiently
