From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add elastic beat shippers
Date: Sun, 26 Feb 2017 21:35:15 +0000
Message-ID: <23227.c282589608@nixpkgs.nixlore.dev>
In-Reply-To: <23227@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227#issuecomment-282589608
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I tried building the beats from source I failed so this was the next best thing to get them working on NixOS ;)

Regarding the patchelf command:
Two of the four beats require patchelf to be run on them in order to work on NixOS. Seems like it is not done by default.
