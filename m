From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Tue, 23 Jan 2018 16:20:42 +0000
Message-ID: <34188.c359844466@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#issuecomment-359844466
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding `--skip-pip`:
> When I disable that option, not even the frontend component can be loaded because home-assistant isn't able to import pip. I have no idea why.

Provide `pip` conditionally?

> Could you please have a look at whether I implemented extraPackages exactly as you intended it to be?

Exactly as intended! :+1:
