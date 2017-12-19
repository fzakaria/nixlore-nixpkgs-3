From: "kevin-hanselman" <kevin-hanselman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: ipfs check not working
Date: Tue, 19 Dec 2017 04:26:22 +0000
Message-ID: <32059.c352636438@nixpkgs.nixlore.dev>
In-Reply-To: <32059@nixpkgs.nixlore.dev>
References: <32059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32059#issuecomment-352636438
X-GitHub-Login: kevin-hanselman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I'm not precisely sure what you mean. The top line of this file is the culprit: https://github.com/firehol/netdata/blob/master/plugins.d/python.d.plugin

Again, if anyone can chime in, I'm happy to make the changes. I'm just at a bit of a loss as to where to start on the NixOS side.
