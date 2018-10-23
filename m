From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Tue, 23 Oct 2018 08:49:21 +0000
Message-ID: <48695.c432156205@nixpkgs.nixlore.dev>
In-Reply-To: <48695@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#issuecomment-432156205
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slight change of plans.

With this commit, we *can* swap python2 for python3 to run synapse using python3 instead.

The reason for not making the switch is that a number of CLI tools provided with synapse do not yet work under py3 despite synapse running fine.

So this doesn't actually do anything on its own except to prepare for the upcoming py3 switch.

Cc: @Ralith @roblabla @Ekleog
