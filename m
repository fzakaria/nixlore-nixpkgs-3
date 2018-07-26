From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Thu, 26 Jul 2018 02:32:35 +0000
Message-ID: <42075.c407956702@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-407956702
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~also, dumb question, but is makeWrapper even getting called? I see you have the args but I don't know if it's getting called or not, as I don't see anywhere the LD_LIBRARY_PATH is being set.~~

scratch that, just realized that makeWrapperArgs is a parameter of buildPythonApplication. Hmm.
