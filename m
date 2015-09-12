From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers with more security constraints
Date: Sat, 12 Sep 2015 13:46:49 +0000
Message-ID: <9804.c139772164@nixpkgs.nixlore.dev>
In-Reply-To: <9804@nixpkgs.nixlore.dev>
References: <9804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9804#issuecomment-139772164
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent systemd-nspawn has very cool features similar to runc, plus systemd-nspawn has a great integration with the host systemd. I often use `systemctl -M machine` to control the container systemd. I wouldn't replace systemd-nspawn with runc.
