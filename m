From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Thu, 20 Jun 2019 19:03:13 +0000
Message-ID: <30459.c504144904@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-504144904
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While #61971 did fix the issue, later changes introduced the same problem again for the wg peers. They will not get started properly because of oneshot type and no dns available at bootup.
