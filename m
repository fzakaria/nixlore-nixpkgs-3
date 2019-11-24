From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: move "networking.connman" options to "services.connman"
Date: Sun, 24 Nov 2019 14:16:48 +0000
Message-ID: <74030.c557892803@nixpkgs.nixlore.dev>
In-Reply-To: <74030@nixpkgs.nixlore.dev>
References: <74030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74030#issuecomment-557892803
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we shouldn't have `services.networking.connman` but rather just have `services.connman`. Generally I don't think we should have `services.networking` as a lot of services have something to do with networking to varying degree and it will be impossible to draw a line where it belongs.
