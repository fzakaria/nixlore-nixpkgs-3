From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Tue, 23 Oct 2018 14:39:28 +0000
Message-ID: <48695.c432274603@nixpkgs.nixlore.dev>
In-Reply-To: <48695@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#issuecomment-432274603
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OTOH I wonder, why is an override of python2 required?

Because it makes it super easy to build either with python2 or python3 and I was trying to actually override the ```affinity``` derivation to make it work with py3 but that turned out not to be necessary admittedly.
