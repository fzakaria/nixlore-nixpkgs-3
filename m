From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine does not finish shutdown using `shutdown`
Date: Fri, 09 Feb 2018 02:15:25 +0000
Message-ID: <34476.c364314324@nixpkgs.nixlore.dev>
In-Reply-To: <34476@nixpkgs.nixlore.dev>
References: <34476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34476#issuecomment-364314324
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a service is taking too long to stop? systemd as a default timeout of 90s before it forces it to exit.
Do you see something like "A stop job is running..."?
