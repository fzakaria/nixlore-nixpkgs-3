From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmidi: add PulseAudio support
Date: Wed, 11 Sep 2019 17:16:31 +0000
Message-ID: <67553.c530477471@nixpkgs.nixlore.dev>
In-Reply-To: <67553@nixpkgs.nixlore.dev>
References: <67553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67553#issuecomment-530477471
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the latest commit doesn't add pulseaudio to buildInputs. And technically this doesn't support darwin properly, but that's for another PR perhaps.
