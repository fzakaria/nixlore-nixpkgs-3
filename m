From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/httpd: module cleanup
Date: Wed, 06 Nov 2019 20:56:41 +0000
Message-ID: <72789.r312737487@nixpkgs.nixlore.dev>
In-Reply-To: <72789@nixpkgs.nixlore.dev>
References: <72789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72789#pullrequestreview-312737487
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with the changes in here (but haven't tested myself).

Thanks a lot for doing this!

We might want to also drop `logDir`, and use `LogsDirectory` aswell.

Reviewed-by: flokli <flokli@users.noreply.github.com>
