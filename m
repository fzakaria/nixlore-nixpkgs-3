From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: add missing systemd restart options
Date: Thu, 21 Feb 2019 14:57:55 +0000
Message-ID: <56152.r206349913@nixpkgs.nixlore.dev>
In-Reply-To: <56152@nixpkgs.nixlore.dev>
References: <56152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56152#pullrequestreview-206349913
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On bootstrap both processes do fail but are somehow restarted nonetheless. As it's the behavior we want, we should definitely add this explicitly.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
