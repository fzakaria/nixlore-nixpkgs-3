From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: move "networking.connman" options to "services.connman"
Date: Sun, 24 Nov 2019 15:13:43 +0000
Message-ID: <74030.c557897885@nixpkgs.nixlore.dev>
In-Reply-To: <74030@nixpkgs.nixlore.dev>
References: <74030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74030#issuecomment-557897885
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin Sure, I don't have any problem with that approach. We should probably also move `services.networking.websockify` to `services.websockify` then. This would render the services.networking namespace empty.
