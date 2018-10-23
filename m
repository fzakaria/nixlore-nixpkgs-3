From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Tue, 23 Oct 2018 12:10:21 +0000
Message-ID: <48695.c432220364@nixpkgs.nixlore.dev>
In-Reply-To: <48695@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#issuecomment-432220364
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This, in its current state, looks like a rather harmless refactoring of synapse. OTOH I wonder, why is an override of `python2` required? I can't really see the point over directly defining the packages in the `let` binding?

Anyway, it'll be great when python3 support will be complete!

@GrahamcOfBorg test matrix-synapse
