From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-full: 4.1.4 -> 4.2
Date: Thu, 22 Aug 2019 15:08:02 +0000
Message-ID: <67205.c523947068@nixpkgs.nixlore.dev>
In-Reply-To: <67205@nixpkgs.nixlore.dev>
References: <67205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67205#issuecomment-523947068
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on ``darwin`` as we have ```g++: error: unrecognized command line option '-msse4.2'```.
