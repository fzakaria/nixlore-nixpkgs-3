From: "fbergroth" <fbergroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] voxtype: add OSD frontends, fix PATH wrapping, enable upstream features
Date: Wed, 26 Aug 2026 10:14:20 +0000
Message-ID: <542882.c5423845859@nixpkgs.nixlore.dev>
In-Reply-To: <542882@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882#issuecomment-5423845859
X-GitHub-Login: fbergroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260826101420.Mm5Daom703Ht9WCzOR-sUMmJsSu-YBMnf4c3Ub0gl8U@z>

Voxtype meeting mode seems to call out to parec and pactl, so perhaps pulseaudio should be included in path as well?
