From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Tue, 23 Oct 2018 17:33:53 +0000
Message-ID: <48695.c432344411@nixpkgs.nixlore.dev>
In-Reply-To: <48695@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#issuecomment-432344411
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it somehow feels a bit like unneeded complexity, then?

Apart from that (feel free to ignore, it's marginal), r+ from me :)

Also I'm wondering, you say:

> The reason for not making the switch is that a number of CLI tools provided with synapse do not yet work under py3 despite synapse running fine.

Do you think it'd be possible to add a test / enrich the matrix-synapse test so that the error you initially made could be detected? (I must say I didn't check which tools don't work yet under py3)
