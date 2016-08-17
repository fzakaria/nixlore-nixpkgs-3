From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several packages have sbin folders
Date: Wed, 17 Aug 2016 09:57:10 +0000
Message-ID: <11939.c240367452@nixpkgs.nixlore.dev>
In-Reply-To: <11939@nixpkgs.nixlore.dev>
References: <11939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11939#issuecomment-240367452
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe there is a fixupPhase that moves all sbin items to bin, but then symlinks sbin to bin incase sbin paths where hard-coded into things

that may be part of what is adding confusion to this
