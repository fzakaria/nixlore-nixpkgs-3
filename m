From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Mon, 19 Jan 2015 17:17:30 +0000
Message-ID: <5832.c70528996@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70528996
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 depends on how nginx is configured. Mine doesn't need any ip to be up because it binds to 0.0.0.0. 

However yes, there's certainly room for improvement. For example, I don't want to wait for an ip if my nginx listen to 0.0.0.0 or loopback. I never used networkd though.
