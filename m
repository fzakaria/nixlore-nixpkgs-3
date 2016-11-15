From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use KDE 5 for the graphical installation DVD
Date: Tue, 15 Nov 2016 20:42:07 +0000
Message-ID: <20433.c260761434@nixpkgs.nixlore.dev>
In-Reply-To: <20433@nixpkgs.nixlore.dev>
References: <20433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20433#issuecomment-260761434
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I'm surprised there's no size increase. I just upgraded my 16.09 machine from KDE 4 to 5, and the system closure size went from 3.1 GB to 4.3 GB! (And that's despite the fact that I disabled some packages like kde4.ktorrent and kde4.kdemultimedia.)
