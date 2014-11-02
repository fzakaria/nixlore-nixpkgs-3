From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to start due to dbus permission issue
Date: Sun, 02 Nov 2014 21:27:23 +0000
Message-ID: <4546.c61424448@nixpkgs.nixlore.dev>
In-Reply-To: <4546@nixpkgs.nixlore.dev>
References: <4546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4546#issuecomment-61424448
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that dbus does not have the time to reload the configuration. In fact, doing `systemctl start NetworkManager` afterwards work.
