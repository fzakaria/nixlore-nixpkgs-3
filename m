From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Sat, 09 Jan 2021 18:23:32 +0000
Message-ID: <52411.c757347201@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-757347201
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These kind of debugging sessions should probably better be handled in the forum, or a separate issue.

This issue is about adding support for wireguard with network namespaces, which is somewhat blocked on networkd support for namespaces, as per https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-631985762. We can re-visit this once it has landed.

In the meantime, using wg-quick for such usecases seems to work. Let's close this issue, and open a new one once there's something actionable.
