From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.17.3 -> 1.18.0
Date: Fri, 24 Apr 2020 05:15:44 +0000
Message-ID: <85869.c618806252@nixpkgs.nixlore.dev>
In-Reply-To: <85869@nixpkgs.nixlore.dev>
References: <85869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85869#issuecomment-618806252
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you know if I can enforce a specific go version for buildGoPackage?

Easiest is probably `buildGo113Package` (or `buildGo113Module` if you go down that route)
