From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sickgear: init at 0.17.5
Date: Thu, 13 Sep 2018 10:25:26 +0000
Message-ID: <46538.c420959308@nixpkgs.nixlore.dev>
In-Reply-To: <46538@nixpkgs.nixlore.dev>
References: <46538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46538#issuecomment-420959308
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rembo10 Calling the module sickbeard if that is the original software makes sense to me. The biggest thing is just to add the package option so we only need 1 service instead of 2 or 3 identical services.
