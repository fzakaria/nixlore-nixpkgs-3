From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmix: init at 16.12.1
Date: Wed, 01 Feb 2017 00:02:25 +0000
Message-ID: <22324.c276533395@nixpkgs.nixlore.dev>
In-Reply-To: <22324@nixpkgs.nixlore.dev>
References: <22324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22324#issuecomment-276533395
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further to our exchange on the referenced issue:

a) change the title of the PR and commit to "kmix: init at 16.12.1"

b) get rid of the commented out ```propagatedBuildInputs``` if they are not in use

c) you can add ```libpulseaudio``` and ```alsaLib``` to line 5 as well as ```buildInputs``` to get support for pulse/alsa.

To answer your question, if you don't specify the dependency, kmix will not know about it.
