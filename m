From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update supervise, supervise_api
Date: Wed, 03 Jan 2018 22:40:14 +0000
Message-ID: <33144.c355148196@nixpkgs.nixlore.dev>
In-Reply-To: <33144@nixpkgs.nixlore.dev>
References: <33144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33144#issuecomment-355148196
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this was waiting to merge, I think @FRidh automatically updated pythonPackages.supervise_api, but it has new deps on Python 2 so it's not quite right. But my amended commit fixes it.
