From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmidi: add PulseAudio support
Date: Tue, 27 Aug 2019 19:09:08 +0000
Message-ID: <67553.r280412201@nixpkgs.nixlore.dev>
In-Reply-To: <67553@nixpkgs.nixlore.dev>
References: <67553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67553#pullrequestreview-280412201
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you change platforms to `unix` and use `with stdenv.lib;`?
