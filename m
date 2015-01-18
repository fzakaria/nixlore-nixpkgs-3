From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Sun, 18 Jan 2015 23:01:59 +0000
Message-ID: <5832.c70430934@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70430934
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arno01 eh eh no, services should not hang until they become fully operative but as long as they are started. That's the definition of "active" in systemd. Waiting for an ip is a different kind of signal.
