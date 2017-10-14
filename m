From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: run parted with --script option
Date: Sat, 14 Oct 2017 12:08:04 +0000
Message-ID: <30270.c336630839@nixpkgs.nixlore.dev>
In-Reply-To: <30270@nixpkgs.nixlore.dev>
References: <30270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30270#issuecomment-336630839
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When parted hangs, it has prompted the user for input and is waiting for a reply. Why isn't the prompt seen in the log? Doesn't the NixOS testing framework log stdout?
