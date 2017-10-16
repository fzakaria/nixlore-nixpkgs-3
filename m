From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser cannot install extension via browser
Date: Mon, 16 Oct 2017 01:35:46 +0000
Message-ID: <30443.c336758606@nixpkgs.nixlore.dev>
In-Reply-To: <30443@nixpkgs.nixlore.dev>
References: <30443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30443#issuecomment-336758606
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The from-source version relies on a different mechanism for preloading extensions. I expect that using the same mechanism in the binary version would remove the need for the symlink.
