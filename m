From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timedated can't start because of missing /etc/localtime
Date: Wed, 04 Sep 2019 11:25:00 +0000
Message-ID: <67673.c527859105@nixpkgs.nixlore.dev>
In-Reply-To: <67673@nixpkgs.nixlore.dev>
References: <67673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67673#issuecomment-527859105
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting `time.timeZone = "Europe/Paris";` as a dummy value.
