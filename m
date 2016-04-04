From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn service waits a long time and fails
Date: Mon, 04 Apr 2016 08:11:54 +0000
Message-ID: <7703.c205184620@nixpkgs.nixlore.dev>
In-Reply-To: <7703@nixpkgs.nixlore.dev>
References: <7703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7703#issuecomment-205184620
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc why? openvpn has been patched to use sd_notify for the client, but not for the server. In what way this can be closed?
