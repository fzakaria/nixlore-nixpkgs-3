From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.macfsevents: init at 0.8.1
Date: Sun, 13 May 2018 10:08:54 +0000
Message-ID: <36825.c388615520@nixpkgs.nixlore.dev>
In-Reply-To: <36825@nixpkgs.nixlore.dev>
References: <36825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36825#issuecomment-388615520
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still the problem with the whole macOS frameworks don't work properly with python issue. I have no idea how to properly solve this except wrapping all downstream applications, which is somewhat ugly. I guess, I'm closing this for now.
