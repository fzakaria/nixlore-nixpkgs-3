From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Wed, 08 Jan 2020 19:34:18 +0000
Message-ID: <67664.c572222435@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#issuecomment-572222435
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: This is kind of blocked on https://github.com/omarroth/invidious/issues/923, I have no idea how to solve that issue. I could downgrade to version 0.19.1 which works, but that version doesn't play all videos because it doesn't have QUIC support, and 0.20.1 does have QUIC support but it doesn't run successfully, caused by the implementation of QUIC support..
